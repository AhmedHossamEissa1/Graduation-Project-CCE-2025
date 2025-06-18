import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/get_audio_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetectionCubit extends Cubit<DetectionStates> {
  bool isLoading = false;

  DetectionCubit() : super(AudioInitial());

  Future<void> fetchAudios() async {
    emit(DetectionLoading());

    try {
      final audioService = GetAudioService();
      final audios = await audioService.fetchAudios();

      emit(AudioLoaded(audios: audios));
    } catch (e) {
      emit(DetectionError('Error loading audios: $e'));
    }
  }

  void addAudio(String filePath, String prediction) {
    isLoading = false;

    final List<AudioModel> currentAudios =
        state is AudioLoaded ? List.from((state as AudioLoaded).audios) : [];

    currentAudios.add(AudioModel(
      filePath: filePath,
      timestamp: returnDateNow(),
      prediction: prediction,
    ));

    emit(AudioLoaded(audios: currentAudios));
  }

  void startLoading() {
    isLoading = true;
    emit(DetectionLoading());
  }

  void clearAudios() {
    emit(AudioLoaded(audios: []));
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
