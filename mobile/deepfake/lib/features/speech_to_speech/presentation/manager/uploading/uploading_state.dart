part of 'uploading_cubit.dart';

@immutable
abstract class UploadingState {
  final String cardId;
  const UploadingState(this.cardId);
}

class UploadingInitial extends UploadingState {
  const UploadingInitial(super.cardId);
}

class UploadingLoading extends UploadingState {
  const UploadingLoading(super.cardId);
}

class UploadingSuccess extends UploadingState {
  final String filePath; // Path to the uploaded audio file
  const UploadingSuccess(super.cardId, this.filePath);
}

class UploadingError extends UploadingState {
  final String error;
  const UploadingError(super.cardId, this.error);
}

class UploadingComplete extends UploadingState {
  const UploadingComplete(super.cardId);
}

class GoToConvert extends UploadingState {
  const GoToConvert(super.cardId);
}

class RecordComplete extends UploadingState {
  final String filePath;

  const RecordComplete(super.cardId, this.filePath);
}

