import 'package:deepfake/features/text_to_speech/views/widgets/text_to_speech_view_body.dart';
import 'package:flutter/material.dart';

class TextToSpeechView extends StatelessWidget {
  const TextToSpeechView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextToSpeechViewBody(),
    );
  }
}