import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;

class DetectionCubit extends Cubit<DetectionStates> {
  bool isLoading = false;
  DetectionCubit() : super(AudioInitial());

  void addAudio(String filePath,String prediction) {
     isLoading = false;
    final List<AudioModel> currentAudios =
        state is AudioLoaded ? List.from((state as AudioLoaded).audios) : [];

    currentAudios.add(AudioModel( filePath: filePath, timestamp: ReturnDateNow(), prediction: prediction));
    emit(AudioLoaded(audios: currentAudios));
  }
   void startLoading() {
    isLoading = true;
    emit(DetectionLoading()); // Add a loading state if needed
  }

  void clearAudios() {
    emit(AudioLoaded(audios: [])); // Clear the list
  }

  Future<void> uploadAndDetectAudio(String filePath) async {
    emit(LoadingButton());

    try {
      FormData formData = FormData.fromMap({
        "audio": await MultipartFile.fromFile(filePath, filename: p.basename(filePath)),
      });

      Response response = await Dio().post(
        "YOUR_BACKEND_URL_HERE", // Replace with actual backend endpoint
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );

      if (response.statusCode == 200) {
        emit(DetectionSuccess(jsonResponse: response.data));
      } else {
        emit(DetectionError("Error: ${response.statusCode}"));
      }
    } catch (e) {
      emit(DetectionError("Upload failed: $e"));
    }
  }
}
