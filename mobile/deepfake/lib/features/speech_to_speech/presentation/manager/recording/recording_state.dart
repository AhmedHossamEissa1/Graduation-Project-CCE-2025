part of 'recording_cubit.dart';

@immutable
abstract class RecordingState {}

// Initial state when the app starts
class RecordingInitial extends RecordingState {}

// State when recording is in progress
class RecordingInProgress extends RecordingState {}

// State when recording is complete and file is available
class RecordingComplete extends RecordingState {
  final String filePath;
  RecordingComplete(this.filePath);
}

// State when a recording is being played
class RecordingPlaying extends RecordingState {
  final String? filePath;
  RecordingPlaying(this.filePath);
}

// State when playback is paused
class RecordingPaused extends RecordingState {
  final String? filePath;
  RecordingPaused({this.filePath});
}

// State when an error occurs
class RecordingError extends RecordingState {
  final String message;
  RecordingError(this.message);
}

class RecordingUploadLoading extends RecordingState {}

class RecordingUploadSuccess extends RecordingState {
  final String audioPath;

  RecordingUploadSuccess({required this.audioPath});
}

class RecordingUploadFailure extends RecordingState {
  final String errMessage;

  RecordingUploadFailure({required this.errMessage});
}
