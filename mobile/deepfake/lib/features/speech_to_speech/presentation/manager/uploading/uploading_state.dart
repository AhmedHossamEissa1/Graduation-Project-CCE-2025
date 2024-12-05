part of 'uploading_cubit.dart';

@immutable
sealed class UploadingState {
  final String cardId;

  const UploadingState(this.cardId);
}

final class UploadingInitial extends UploadingState {
  const UploadingInitial(super.cardId);
}

final class UploadingLoading extends UploadingState {
  const UploadingLoading(super.cardId);
}

final class UploadingSuccess extends UploadingState {
  final String url;

  const UploadingSuccess(super.cardId, this.url);
}

final class UploadingError extends UploadingState {
  final String message;

  const UploadingError(super.cardId, this.message);
}
final class UploadingComplete extends UploadingState {
  const UploadingComplete(super.cardId);
}
