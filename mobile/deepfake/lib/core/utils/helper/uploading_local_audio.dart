import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

void uploadingLocalAudio(UploadingState state, BuildContext context) {
  if (state is UploadingSuccess) {
    final voiceModel = state.voiceModel; // Ensure the file is uploaded
    GoRouter.of(context).push(
        // Navigate to Result View with the file path
        AppRouter.kResultView,
        extra: ResultViewArgs(
          voiceModel: voiceModel,
          isNewPushed: false,
        ));

    BlocProvider.of<UploadingCubit>(context).goToConvert("card2");
  } else if (state is UploadingError) {
    // Show error message
    customScaffold(context,
        message: "Error Uploading Audio, ${state.error}, pleas try agian",
        contentType: ContentType.failure);
  } else {
    customScaffold(context, message: S.of(context).UploadWarning);
  }
}
