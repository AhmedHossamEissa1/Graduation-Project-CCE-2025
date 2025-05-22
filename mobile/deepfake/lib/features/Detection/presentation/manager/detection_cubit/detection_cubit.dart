import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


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
    final List<AudioModel> updatedAudios =
        (state as AudioLoaded).audios.where((audio) => audio.filePath != filePath).toList();

    emit(AudioLoaded(audios: updatedAudios));
  }
}
Future<void> fetchAudios(Emitter<DetectionStates> emit, String token) async {
  emit(DetectionLoading());

  try {
    final dio = Dio();

    final response = await dio.get(
      'http://your-server-ip:your-port/userDataWithAudio',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token', // if needed
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;

      final audios = data.map((json) => AudioModel.fromJson(json)).toList();

      emit(AudioLoaded(audios: List<AudioModel>.from(audios)));
    } else {
      emit(DetectionError('Failed to load audios: ${response.statusMessage}'));
    }
  } catch (e) {
    emit(DetectionError('Error: $e'));
  }
}


}