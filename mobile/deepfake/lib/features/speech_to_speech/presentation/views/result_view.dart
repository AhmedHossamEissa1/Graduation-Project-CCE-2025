import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/result_view_body.dart';
import 'package:flutter/material.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: ResultViewBody(),
        ),
      ),
    );
  }
}
