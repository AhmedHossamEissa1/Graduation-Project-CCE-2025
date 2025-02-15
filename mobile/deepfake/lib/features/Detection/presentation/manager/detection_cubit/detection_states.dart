import 'package:deepfake/core/utils/models/audio_model.dart';

abstract class DetectionStates {
  @override
  List<Object> get props => [];
}

class AudioInitial extends DetectionStates {}

class LoadingButton extends DetectionStates {}

class AudioLoaded extends DetectionStates {
  final List<AudioModel> audios;

  AudioLoaded({required this.audios});

  @override
  List<Object> get props => [audios];
}
