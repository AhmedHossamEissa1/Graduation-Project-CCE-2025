import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:meta/meta.dart';

part 'uploading_state.dart';

class UploadingCubit extends Cubit<UploadingState> {
  UploadingCubit() : super(const UploadingInitial(""));

  Future<void> upload(String cardId) async {
    emit(UploadingLoading(cardId));

    try {
      log("Opening file picker...");
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio, // Restrict to audio files
      );

      if (result == null) {
        log("No file selected");
        emit(UploadingError(cardId, "No file selected"));
        return;
      }

      final file = result.files.first;
      log("Selected file: ${file.name}, Path: ${file.path}");

      if (file.path == null) {
        emit(UploadingError(cardId, "Invalid file path"));
        return;
      }

      emit(UploadingSuccess(cardId, file.path!));
    } catch (e) {
      emit(UploadingError(cardId, e.toString()));
    }
  }

  void completeUpload(String cardId) {
    emit(UploadingComplete(cardId));
  }

    void goToConvert(String cardId) {
    emit(GoToConvert(cardId));
  }
}
