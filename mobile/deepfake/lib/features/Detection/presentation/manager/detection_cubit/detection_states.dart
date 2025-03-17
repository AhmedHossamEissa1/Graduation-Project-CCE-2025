import 'package:deepfake/core/utils/models/audio_model.dart';

abstract class DetectionStates {
  @override
  List<Object> get props => [];
}

class AudioInitial extends DetectionStates {}

class DetectionLoading extends DetectionStates {}

class LoadingButton extends DetectionStates {}

class AudioLoaded extends DetectionStates {
  final List<AudioModel> audios;

  AudioLoaded({required this.audios});

  @override
  List<Object> get props => [audios];
}

class DetectionSuccess extends DetectionStates {
  final Map<String, dynamic> jsonResponse;

  DetectionSuccess({required this.jsonResponse});

  @override
  List<Object> get props => [jsonResponse];
}

class DetectionError extends DetectionStates {
  final String message;

  DetectionError(this.message);

  @override
  List<Object> get props => [message];
}
