import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'uploading_state.dart';

class UploadingCubit extends Cubit<UploadingState> {
  UploadingCubit() : super(const UploadingInitial(""));

  Future<void> upload(String cardId) async {
    emit(UploadingLoading(cardId));
    try {
      await Future.delayed(const Duration(seconds: 2));

      emit(UploadingSuccess(cardId, "test"));
    } catch (e) {
      emit(UploadingError(cardId, e.toString()));
    }
  }
    void completeUpload(String cardId) {
    emit( UploadingComplete(cardId)); 
  }
}
