import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomSubmitButtonRecording extends StatelessWidget {
  const CustomSubmitButtonRecording({
    super.key,
    this.shadows = const [
      BoxShadow(
        color: Color.fromARGB(255, 212, 212, 212),
        blurRadius: 10,
        offset: Offset(0, 0),
      ),
    ],
    this.color = kPrimaryColor,
    required this.onPressed,
  });

  final List<BoxShadow>? shadows;
  final Color? color;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordingCubit, RecordingState>(
      builder: (context, state) {
        if (state is RecordingComplete ||
            state is RecordingPaused ||
            state is RecordingPlaying) {
          final filePath = (state is RecordingComplete)
              ? state.filePath
              : (state is RecordingPaused
                  ? state.filePath
                  : (state is RecordingPlaying ? state.filePath : null));

          if (filePath != null) {
            return SubmitButtonBody(
              shadows: shadows,
              color: color,
              onPressed: () async {
                final cubit = context.read<RecordingCubit>();
                // GoRouter.of(context).push(
                //   AppRouter.kResultView,
                //   extra: voiceModel,
                // );

                try {
                  // Stop ongoing operations
                  if (state is RecordingPlaying) {
                    await cubit.stopPlayback();
                  }
                  if (state is RecordingInProgress) {
                    await cubit.stopRecording();
                  }

                  // Double-check to ensure everything is stopped
                  if (cubit.state is RecordingPlaying ||
                      cubit.state is RecordingInProgress) {}

                  // Close the cubit to prevent further emissions
                  await cubit.stopPlayback(); //this one
                  await cubit.close(); //and this one

                  // Navigate to the next screen
                  if (context.mounted) {
                    context.pushReplacement(
                      AppRouter.kResultView,
                      extra: ResultViewArgs(
                        voiceModel: VoiceModel(
                          path: filePath,
                          title: filePath.split("/").last,
                        ),
                        isNewPushed: false,
                      ),
                    );
                  }
                } catch (e) {
                  customScaffold(context, message: "Error processing audio");
                  print('Error during navigation: $e');
                }
              },
            );
          } else {
            customScaffold(context, message: S.of(context).record_first);
          }
        }
        return SubmitButtonBody(
          shadows: shadows,
          color: color,
          onPressed: () {
            customScaffold(context, message: S.of(context).record_first);
          },
        );
      },
    );
  }
}

class SubmitButtonBody extends StatelessWidget {
  const SubmitButtonBody({
    super.key,
    required this.shadows,
    required this.color,
    required this.onPressed,
  });

  final List<BoxShadow>? shadows;
  final Color? color;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: shadows,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: onPressed ?? () {},
          child: Text(S.of(context).Submit, style: Styles.textStyle16),
        ),
      ),
    );
  }
}
