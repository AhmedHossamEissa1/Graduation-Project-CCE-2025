import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'tts_state.dart';
import '../../../../../core/utils/entities/user_entity.dart';

class TtsCubit extends Cubit<TtsState> {
  final Dio _dio = Dio();

  TtsCubit() : super(TtsState.initial());

  Future<void> sendTextToSpeechAPI(String characterId, String text, UserEntity user) async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final response = await _dio.post(
        'http://10.0.2.2:4000/tts', // Replace with actual API
        data: {
          "character_id": characterId,
          "text": text,
          "user": {
            "id": user.id,
            "country": user.country,
            "first_name": user.firstName,
            "last_name": user.lastName,
            "email": user.email,
            "authorized_message": user.authorizedMessage,
            "password": user.password, // Send hashed password if needed
          }
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
          responseType: ResponseType.bytes, // Expecting an audio file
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
        emit(state.copyWith(isLoading: false, errorMessage: "Server error: ${response.statusCode}"));
      }
    } catch (e) {
      print("❌ Unexpected Error: $e");
      emit(state.copyWith(isLoading: false, errorMessage: "Unexpected error: $e"));
    }
  }
}
