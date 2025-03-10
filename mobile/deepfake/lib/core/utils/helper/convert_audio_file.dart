import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/helper/uploading_local_audio.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

Future<void> convertAudiofile(UploadingState state, BuildContext context,
    {bool withMusic = false}) async {
  var agument = uploadingLocalAudio(state, context);
  if (agument.voiceModel.title != "" && agument.voiceModel.path != "") {
    await context.read<UploadingCubit>().uploadAudioToModel(
        path: agument.voiceModel.path, cardId: "card2", withMusic: withMusic);
  }
  final currentState = context.read<UploadingCubit>().state;
  if (currentState is UploadSuccessToModel) {
    GoRouter.of(context).push(
        // Navigate to Result View with the file path
        AppRouter.kResultView,
        extra: agument);
  }
}
