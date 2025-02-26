import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:deepfake/core/utils/helper/open_file.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:meta/meta.dart';

part 'uploading_state.dart';

class UploadingCubit extends Cubit<UploadingState> {
  UploadingCubit() : super(const UploadingInitial(""));

  Future<void> upload(String cardId) async {
    emit(UploadingLoading(cardId));

    try {
      log("Opening file picker...");
      var result = await audioPicker();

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
      openFile(file);
    } catch (e) {
      emit(UploadingError(cardId, e.toString()));
    }
  }

  void completeUpload(String cardId) {
    emit(UploadingComplete(cardId));
  }

  void goToConvert(String cardId) async {
    emit(GoToConvert(cardId));
  }

  void fileRecorded(String cardId) async {
    emit(GoToConvert(cardId));
  }
}
