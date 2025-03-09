import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/text_to_speech/presentation/views/widgets/text_to_speech_view_body.dart';
import 'package:flutter/material.dart';

class TextToSpeechView extends StatelessWidget {
  const TextToSpeechView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
          child: SafeArea(
              child: TextToSpeechViewBody())
      ),
    );
  }
}