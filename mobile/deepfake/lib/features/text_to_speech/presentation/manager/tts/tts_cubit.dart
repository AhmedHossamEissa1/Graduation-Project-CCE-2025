import 'dart:convert';
import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../core/dependency_injection/service_locator.dart';
import '../../../../../core/utils/back_end_endpoints.dart';
import 'tts_state.dart';

class TtsCubit extends Cubit<TtsState> {
  TtsCubit() : super(TtsState.initial());

  Future<void> sendTextToSpeechAPI(String characterId, String text) async {
    log("characterId: in the function of conversion $characterId");
    // Create Dio instance with cookie management (same as CheckAuthService)
    final dio = getIt.get<Dio>()
      ..options = BaseOptions(
        baseUrl: BackEndEndpoints.baseUrl,
      );
    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));
    dio.interceptors.add(CookieManager(cookieJar));

    final cookies =
        await cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
    String cookieHeader =
        cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");

    log("cookies in game");
    log("Cookies before request: ${await cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl))}");

    // Add validation and error handling for characterId parsing
      int parsedCharacterId;
    try {
      parsedCharacterId = int.parse(characterId);
    } catch (e) {
      log("Error parsing characterId: $characterId. Error: $e");
      _handleError('Invalid character ID: $characterId');
      return;
    }

    final data = {
      'text': text,
      'character_id': parsedCharacterId,
    };

    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      log("Sending request to text-to-speech API with data: $data");
      log("characterID when sending request: $characterId");
      log("data . character_id: ${data['character_id']}");
      final response = await dio.post(
        BackEndEndpoints.textToSpeech,
        data: data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Cookie': cookieHeader, // Manually add cookies
          },
          responseType: ResponseType.bytes,
        ),
      );

      if (response.statusCode == 200) {
        final audioBytes = response.data as List<int>;
        final audioUrl = 'data:audio/wav;base64,${base64Encode(audioBytes)}';

        emit(state.copyWith(
          audioUrl: audioUrl,
          isLoading: false,
        ));
      } else {
        _handleError('Server error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      _handleError('Failed to generate speech: ${e.message}');
    }
  }

  void _handleError(String message) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: message,
    ));
  }
}



