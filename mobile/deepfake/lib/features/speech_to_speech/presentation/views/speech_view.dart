import 'dart:developer';

import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/speech_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SpeechView extends StatelessWidget {
  const SpeechView({super.key, this.recordPath});
  final String? recordPath;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          BlocProvider.of<UploadingCubit>(context).goToConvert("card2");
          // BlocProvider.of<UploadingCubit>(context).goToConvert("card3");
          log("message: $result");
        }
      },
      child: Scaffold(
          backgroundColor: Colors.transparent,
          body: GradientBackground(
            child: SafeArea(
              child: SpeechViewBody(
                recordPath: recordPath,
              ),
            ),
          ),),
    );
  }
}
