import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

Future<void> uploadAudioFromRecordingPage(String filePath, RecordingCubit cubit,
    BuildContext context, isMusic,characterId) async {
  ResultViewArgs arguments = ResultViewArgs(
    voiceModel: VoiceModel(
      originalPath: filePath,
      title: filePath.split("/").last,
    ),
  );
  await cubit.uploadAudioToModel(
      path: arguments.voiceModel.originalPath, withMusic: isMusic,characterId: characterId );
  final currentState = context.read<RecordingCubit>().state;
  if (currentState is RecordingUploadSuccess) {
    context.pushReplacement(
      AppRouter.kResultView,
      extra: arguments,
    );
  }
}
