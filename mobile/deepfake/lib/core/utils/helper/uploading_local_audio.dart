import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


bool isUploaded = false;
ResultViewArgs uploadingLocalAudio(UploadingState state, BuildContext context) {
  final VoiceModel voiceModel;
  var audioArg = ResultViewArgs(
    voiceModel: VoiceModel(title: "", originalPath: ""),
  );
  if (state is UploadingSuccess) {
    isUploaded = true;
    voiceModel = state.voiceModel; // Ensure the file is uploaded
    audioArg = ResultViewArgs(
      voiceModel: voiceModel,
    );
    BlocProvider.of<UploadingCubit>(context).goToConvert("card2");
  } else if (state is UploadingError) {
    // Show error message
    customScaffold(context,
        message: "Error Uploading Audio, ${state.error}, pleas try agian",
        contentType: ContentType.failure);
  } else {
    if (!isUploaded) {
  customScaffold(context, message: S.of(context).UploadWarning);
}
else{
  customScaffold(context, message: S.of(context).uploadAgian);
}
  }
  return audioArg;
}
