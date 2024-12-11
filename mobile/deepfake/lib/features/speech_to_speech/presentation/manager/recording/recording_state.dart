part of 'recording_cubit.dart';

@immutable
sealed class RecordingState {}

final class RecordingInitial extends RecordingState {}

class RecordingInProgress extends RecordingState {}

class RecordingComplete extends RecordingState {
  final String filePath;

  RecordingComplete(this.filePath);
}

class RecordingPlaying extends RecordingState {
  final String filePath;

  RecordingPlaying(this.filePath);
}

class RecordingError extends RecordingState {
  final String message;

  RecordingError(this.message);
}

class RecordingPaused extends RecordingState {
  final String? filePath;

  RecordingPaused({this.filePath});
}
