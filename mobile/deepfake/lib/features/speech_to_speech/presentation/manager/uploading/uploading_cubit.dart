import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:meta/meta.dart';

part 'uploading_state.dart';

class UploadingCubit extends Cubit<UploadingState> {
  final AudioRepo audioRepo;

  UploadingCubit(this.audioRepo) : super(const UploadingInitial(""));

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
      VoiceModel voiceModel = VoiceModel(
        originalPath: file.path!,
        title: file.name,
        
      );
      emit(UploadingSuccess(cardId, voiceModel));
      // openFile(file);
    } catch (e) {
      emit(UploadingError(cardId, e.toString()));
    }
  }

  Future<void> uploadAudioToModel(
      {required String path, bool withMusic = false, required cardId,required characterId}) async {
    emit(UploadLoadingToModel(cardId));

    var resutl = await audioRepo.uploadAudio(path, withMusic,characterId);
    resutl.fold((failure) {
      emit(UploadFailureToModel("Error Uploading Audio", S.current.uploadFile));
    }, (audioPath) {
      emit(UploadSuccessToModel(cardId, audioPath: audioPath));
    });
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
