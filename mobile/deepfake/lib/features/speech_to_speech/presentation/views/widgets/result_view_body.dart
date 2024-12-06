import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_controls.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:flutter/material.dart';

class ResultViewBody extends StatelessWidget {
  final String filePath;
  const ResultViewBody({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const CustomAppbar(),
          kSizedBox73,
          MainBackground(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const SizedBox(
                    height: 60,
                  ),
                  const AudioCard(),
                  const SizedBox(
                    height: 96,
                  ),
                  AudioControls(
                    filePath: filePath,
                  ),
                  // CustomControls(),
                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
