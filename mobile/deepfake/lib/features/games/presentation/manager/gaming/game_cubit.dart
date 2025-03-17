import 'dart:convert';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../../../../core/utils/entities/user_entity.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  final Dio _dio = Dio();
  static const int _totalRounds = 5;

  GameCubit() : super(GameState.initial()) {
    _initializeDio();
    fetchNewAudio();
  }

  void _initializeDio() {
    _dio.interceptors.add(CookieManager(CookieJar()));
    _dio.options.validateStatus = (status) => true;
  }

  Future<void> fetchNewAudio() async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final response = await _dio.get(
        'http://10.0.2.2:4000/game',
        options: Options(
          responseType: ResponseType.bytes, // Expect raw audio
          headers: {'Accept': 'audio/wav'},
          followRedirects: false,
        ),
      );

      if (response.statusCode == 200) {
        final typeHeader = response.headers['x-audio-type']?.first;
        final audioBytes = response.data as List<int>;

        print("✅ Audio fetched successfully!");
        print("🔹 Size: ${audioBytes.length} bytes");
        print("🔹 Type from header: $typeHeader");

        if (audioBytes.isEmpty) {
          print("❌ Error: Empty audio data received");
          _handleError('Received empty audio data');
          return;
        }

        final audioUrl = 'data:audio/wav;base64,${base64Encode(audioBytes)}';
        print("🎵 Converted to base64 successfully!");

        emit(state.copyWith(
          audioUrl: audioUrl,
          correctAnswer: typeHeader?.toLowerCase() == 'real',
          isLoading: false,
          currentRound: state.currentRound,
        ));
      } else {
        print("❌ Server Error: ${response.statusCode}");
        _handleError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print("❌ Unexpected Error: $e");
      _handleError('Unexpected error: $e');
    }
  }

  void _handleSuccessResponse(Response response) {
    final typeHeader = response.headers['x-audio-type']?.first;
    final audioBytes = response.data as List<int>;

    if (typeHeader == null) {
      _handleError('Missing audio type header');
      return;
    }

// Convert audio bytes to a base64 URL
    final audioUrl = 'data:audio/ogg;base64,${base64Encode(audioBytes)}';
    emit(state.copyWith(
      audioUrl: audioUrl,
      correctAnswer: typeHeader.toLowerCase() == 'real',
      isLoading: false,
      currentRound: state.currentRound + 1,
    ));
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

  void guess(bool userGuess) {
    if (state.isLoading || state.gameFinished) return;

    final isCorrect = userGuess == state.correctAnswer;
    final newScore = isCorrect ? state.score + 1 : state.score;
    final newRound = state.currentRound + 1;
    emit(state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect ? "Correct!" : "Incorrect!",
      score: newScore,
      currentRound: newRound,
    ));

    if (state.currentRound < _totalRounds) {
      fetchNewAudio();
    } else {
      emit(state.copyWith(gameFinished: true));
    }
  }

  void resetGame() {
    emit(GameState.initial());
    fetchNewAudio();
  }

  void setLoading(bool isLoading) {
    emit(state.copyWith(isLoading: isLoading));
  }
  Future<void> sendTextToSpeechAPI(String characterId, String text, UserEntity user) async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final response = await _dio.post(
        'http://10.0.2.2:4000/tts', // Replace with actual API endpoint
        data: {
          "character_id": characterId,
          "text": text,
          "user": user,

        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
          responseType: ResponseType.bytes, // Expecting audio file
        ),
      );

      if (response.statusCode == 200) {
        final audioBytes = response.data as List<int>;
        final audioUrl = 'data:audio/wav;base64,${base64Encode(audioBytes)}';

        emit(state.copyWith(
          audioUrl: audioUrl,
          isLoading: false,
        ));

        print("✅ TTS Audio received and converted to base64.");
      } else {
        print("❌ Server Error: ${response.statusCode}");
        _handleError('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print("❌ Unexpected Error: $e");
      _handleError('Unexpected error: $e');
    }
  }

}
