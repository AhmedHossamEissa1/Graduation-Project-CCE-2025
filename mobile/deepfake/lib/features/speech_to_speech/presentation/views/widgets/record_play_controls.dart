import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class RecordPlayControls extends StatelessWidget {
  const RecordPlayControls({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordingCubit, RecordingState>(
      builder: (context, state) {
        return Column(
          children: [
            Text(
              S.of(context).RecordControl,
              style: Styles.textStyle14.copyWith(
                color: const Color(0xff0F1D45),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Play/Pause Button
                IconButton(
                  onPressed: (state is RecordingInitial)
                      ? null
                      : () {
                          final recordingCubit = context.read<RecordingCubit>();
                          // Use togglePlayback to properly handle play/pause
                          recordingCubit.togglePlayback();
                        },
                  icon: _getPlayPauseIcon(state),
                ),

                // New Recording Button
                IconButton(
                  onPressed: () {
                    final recordingCubit = context.read<RecordingCubit>();

                    if (state is! RecordingInProgress) {
                      recordingCubit.startRecording();
                    } else {
                      recordingCubit.stopRecording();
                    }
                  },
                  icon: _getRecordIcon(state),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  // Determine the appropriate play/pause icon based on the current state
  Widget _getPlayPauseIcon(RecordingState state) {
    if (state is RecordingPlaying) {
      // Show pause icon when playing
      return const Icon(Icons.pause, color: Colors.blue);
    } else if (state is RecordingComplete) {
      // Show play icon when recording is complete and stopped
      return const Icon(Icons.play_arrow, color: Colors.blue);
    } else if (state is RecordingPaused) {
      // Show play icon when paused
      return const Icon(Icons.play_arrow, color: Colors.blue);
    } else if (state is RecordingInitial) {
      // Show disabled play icon when no recording exists
      return const Icon(Icons.play_arrow, color: Colors.grey);
    }

    // Default case for other states
    return const Icon(Icons.play_arrow, color: Colors.grey);
  }

  // Determine the appropriate record icon based on the current state
  Widget _getRecordIcon(RecordingState state) {
    if (state is RecordingInProgress) {
      return const Icon(Icons.stop, color: Colors.red);
    }
    return SvgPicture.asset(Assets.assetsImagesRecordNewRecord);
  }
}
