import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetectionCubit extends Cubit<DetectionStates> {
  DetectionCubit() : super(AudioInitial());

  void addAudio(String filePath) {
    final List<AudioModel> currentAudios =
        state is AudioLoaded ? List.from((state as AudioLoaded).audios) : [];

    currentAudios.add(AudioModel(filePath: filePath, timestamp: ReturnDateNow()));
    emit(AudioLoaded(audios: currentAudios));
  }

  void clearAudios() {
    emit(AudioLoaded(audios: [])); // Clear the list
  }
}
