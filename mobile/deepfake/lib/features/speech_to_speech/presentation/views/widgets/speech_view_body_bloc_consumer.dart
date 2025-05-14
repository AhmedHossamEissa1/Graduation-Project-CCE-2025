import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/widgets/custom_modal_progress_hud.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/speech_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/helper/build_success_snackbar.dart';

class SpeechViewBodyBlocConsumer extends StatelessWidget {
  const SpeechViewBodyBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadingCubit, UploadingState>(
      listener: (context, state) {
        if (state is UploadSuccessToModel) {
          buildSuccessSnackBar(context, "success");
        }
        if (state is UploadFailureToModel) {
          buildErrorBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        return CustomModalProgressHud(
          isLoading: state is UploadLoadingToModel ? true : false,
          child: const SpeechViewBody(),
        );
      },
    );
  }
}
