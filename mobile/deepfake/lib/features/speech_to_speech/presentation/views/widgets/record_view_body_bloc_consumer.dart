import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/utils/helper/build_success_snackbar.dart';
import 'package:deepfake/core/widgets/custom_modal_progress_hud.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecordViewBodyBlocConsumer extends StatelessWidget {
  const RecordViewBodyBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecordingCubit, RecordingState>(
      listener: (context, state) {
        if (state is RecordingUploadSuccess) {
          buildSuccessSnackBar(context, "success");
        }
        if (state is RecordingUploadFailure) {
          buildErrorBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        return CustomModalProgressHud(
          isLoading: state is RecordingUploadLoading ? true : false,
          child: const RecordViewBody(),
        );
      },
    );
  }
}
