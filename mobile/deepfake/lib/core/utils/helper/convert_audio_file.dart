import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/helper/uploading_local_audio.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';



Future<void> convertAudiofile(UploadingState state, BuildContext context,
    {bool withMusic = false, characterId}) async {
  var argument = uploadingLocalAudio(state, context);
  log("characterId: $characterId");
  log("argument.voiceModel.newVoicePath: ${argument.voiceModel.newVoicePath}");
  log("argument.voiceModel.originalPath: ${argument.voiceModel.originalPath}");

    if (argument.voiceModel.title != "" &&
        argument.voiceModel.originalPath != "") {
      await context.read<UploadingCubit>().uploadAudioToModel(
          path: argument.voiceModel.originalPath,
          cardId: "card2",
          withMusic: withMusic,
          characterId: characterId);
    }
  
  final currentState = context.read<UploadingCubit>().state;
  if (currentState is UploadSuccessToModel) {
    String filePath = currentState.audioPath;
    argument.voiceModel.newVoicePath =
        filePath; // Update the path in the argument to output the file path
    GoRouter.of(context).push(
        // Navigate to Result View with the file path
        AppRouter.kResultView,
        extra: argument);
  }
}
