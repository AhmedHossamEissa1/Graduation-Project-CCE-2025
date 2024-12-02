part of 'uploading_cubit.dart';

@immutable
sealed class UploadingState {}

final class UploadingInitial extends UploadingState {
}

final class UploadingLoading extends UploadingState {
}

final class UploadingSuccess extends UploadingState {
  final String url;
  UploadingSuccess(this.url);
}

final class UploadingError extends UploadingState {
  final String message;
  UploadingError(this.message);
}
