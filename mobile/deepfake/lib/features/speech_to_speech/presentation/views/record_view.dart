import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_view_body_bloc_consumer.dart';
import 'package:flutter/material.dart';

class RecordView extends StatelessWidget {
  const RecordView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          child: RecordViewBodyBlocConsumer(),
        ),
      ),
    );
  }
}
