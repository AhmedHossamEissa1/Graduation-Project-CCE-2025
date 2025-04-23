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
  // Path to the uploaded audio file
  final VoiceModel voiceModel;
  const UploadingSuccess(super.cardId, this.voiceModel);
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

class UploadLoadingToModel extends UploadingState {
  const UploadLoadingToModel(super.cardId);
}

class UploadSuccessToModel extends UploadingState {
  final String audioPath;
  const UploadSuccessToModel(super.cardId, {required this.audioPath});
}

class UploadFailureToModel extends UploadingState {
  final String errMessage;
  const UploadFailureToModel(super.cardId, this.errMessage);
}
