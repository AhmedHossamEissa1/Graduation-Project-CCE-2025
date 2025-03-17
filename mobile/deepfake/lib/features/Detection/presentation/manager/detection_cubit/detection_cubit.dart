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

  void addAudio(String filePath, String prediction) {
    isLoading = false;
    final List<AudioModel> currentAudios =
        state is AudioLoaded ? List.from((state as AudioLoaded).audios) : [];

    currentAudios.add(AudioModel(
        filePath: filePath,
        timestamp: returnDateNow(),
        prediction: prediction));
    emit(AudioLoaded(audios: currentAudios));
  }

  void startLoading() {
    isLoading = true;
    emit(DetectionLoading()); // Add a loading state if needed
  }

  void clearAudios() {
    emit(AudioLoaded(audios: [])); // Clear the list
  }

  void removeAudio(String filePath) {
    if (state is AudioLoaded) {
      final List<AudioModel> updatedAudios = (state as AudioLoaded)
          .audios
          .where((audio) => audio.filePath != filePath)
          .toList();

      emit(AudioLoaded(audios: updatedAudios));
    }
  }
}
