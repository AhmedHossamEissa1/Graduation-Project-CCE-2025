import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/result_view_body.dart';
import 'package:flutter/material.dart';

class ResultView extends StatelessWidget {
  final VoiceModel voiceModel;

  const ResultView(
      {super.key, required this.voiceModel, this.isNewPushed = false});
  final bool? isNewPushed;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ResultViewBody(
          isNewPushed: isNewPushed,
          voiceModel: voiceModel,
        ),
      ),
    );
  }
}
