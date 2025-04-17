import 'dart:convert';
import 'dart:developer';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../../core/utils/entities/user_entity.dart';
import '../../../../../generated/l10n.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  final Dio _dio = Dio();
  static const int _totalRounds = 5;
  late PersistCookieJar _cookieJar;

  GameCubit() : super(GameState.initial()) {
    Future.microtask(() => _initializeDio().then((_) => fetchNewAudio()));
  }

  Future<void> _initializeDio() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      _cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));

      _dio
        ..options.baseUrl = BackEndEndpoints.baseUrl
        ..interceptors.add(CookieManager(_cookieJar))
        ..options.connectTimeout = const Duration(seconds: 15)
        ..options.receiveTimeout = const Duration(seconds: 15)
        ..options.validateStatus = (status) => status! < 500;

      log("🍪 Dio initialized with cookie management");
      await _verifySessionCookies();
    } catch (e) {
      log("❌ Dio initialization error: $e");
      _handleError('Connection initialization failed');
    }
  }

  Future<void> _verifySessionCookies() async {
    final cookies = await _cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
    if (cookies.isEmpty) {
      log("⚠️ No session cookies found - user might be unauthenticated");
    } else {
      log("🔐 Existing cookies: ${cookies.map((c) => "${c.name}=${c.value}").join('; ')}");
    }
  }

  Future<Map<String, String>> _getRequestHeaders() async {
    final cookies = await _cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
    return {
      'Accept': 'audio/wav',
      'Cookie': cookies.map((c) => "${c.name}=${c.value}").join('; '),
    };
  }

  Future<void> fetchNewAudio() async {
    try {
      emit(state.copyWith(
          isLoading: true,
        audioUrl: '',
        errorMessage: null,

      ));
      final headers = await _getRequestHeaders();
      log("🌐 Fetching audio from: ${BackEndEndpoints.baseUrl}/game");
      final response = await _dio.get(
        '${BackEndEndpoints.baseUrl}/game',
        options: Options(
            headers: headers,
            responseType: ResponseType.bytes,
        validateStatus:(status) => true,
        ),
      );
      log("📡 Response status: ${response.statusCode}");
      _handleResponse(response);
    } catch (e) {
      log("❌ Fetch error: $e");
      if (e is DioException) {
        _handleDioError(e);
      } else {
        _handleError('An unexpected error occurred');
      }
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _handleResponse(Response response) {
    if (response.statusCode == 200) {
      _handleSuccess(response);
    } else if (response.statusCode == 401) {
      _handleUnauthorized();
    } else if (response.statusCode == 404) {
      _handleNoAudioAvailable();
    } else {
      log("❗ Unexpected status: ${response.statusCode}");
      _handleError('Server error: ${response.statusCode}');
    }
  }

  void _handleSuccess(Response response) {
    try {
      final audioBytes = response.data as List<int>;
      final typeHeader = response.headers['x-audio-type']?.first;

      if (audioBytes.isEmpty || audioBytes.length < 1024) {
        log("❌ Invalid audio data: ${audioBytes.length} bytes");
        throw Exception('Invalid audio data');
      }

      final audioUrl = 'data:audio/ogg;base64,${base64Encode(audioBytes)}';
      log("✅ Audio fetched successfully! Length: ${audioBytes.length} bytes");

      emit(state.copyWith(
        audioUrl: audioUrl,
        correctAnswer: typeHeader?.toLowerCase() == 'real',
        isLoading: false,
        errorMessage: null,
      ));
    } catch (e) {
      log("❌ Audio processing error: $e");
      _handleError('Invalid audio format');
    }
  }

  void _handleDioError(DioException e) {
    log("❌ Network error: ${e.type} - ${e.message}");

    if (e.response?.statusCode == 401) {
      _handleUnauthorized();
    } else {
      _handleError('Connection error: ${e.message}');
    }
  }

  void _handleUnauthorized() {
    log("🔒 Session expired - requiring reauthentication");
    _handleError('Session expired. Please login again');
    // Add navigation to login if needed
  }

  void _handleNoAudioAvailable() {
    emit(state.copyWith(
      gameFinished: true,
      isLoading: false,
      errorMessage: 'No more audios available',
    ));
  }

  void _handleError(String message) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: message,
    ));
  }

  void setLoading(bool isLoading) {
    emit(state.copyWith(isLoading: isLoading));
  }

  void guess(bool userGuess) {
    if (state.isLoading || state.gameFinished) return;

    final isCorrect = userGuess == state.correctAnswer;
    final newScore = isCorrect ? state.score + 1 : state.score;
    final newRound = state.currentRound + 1;

    emit(state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect
          ? S.current.correctFeedback // Localized "Correct!"
          : S.current.incorrectFeedback, // Localized "Incorrect!"
      score: newScore,
      currentRound: newRound,
    ));

    if (newRound < _totalRounds) {
     fetchNewAudio();
    } else {
      emit(state.copyWith(gameFinished: true));
    }
  }

  void resetGame() {
    emit(GameState.initial());
    fetchNewAudio();
  }

  Future<void> refreshSession() async {
    try {
      log("🔄 Attempting session refresh...");
      final response = await _dio.get(
        '/checkAuth',
        options: Options(validateStatus: (status) => true),
      );

      if (response.statusCode == 200) {
        log("✅ Session refreshed successfully");
        await _verifySessionCookies();
        fetchNewAudio();
      } else {
        _handleError('Session refresh failed');
      }
    } on DioException catch (e) {
      log("❌ Refresh error: ${e.message}");
      _handleError('Session refresh failed: ${e.message}');
    }
  }

  @override
  Future<void> close() async {
    log("🚪 Closing GameCubit resources");
    _dio.close();
    super.close();
  }
}