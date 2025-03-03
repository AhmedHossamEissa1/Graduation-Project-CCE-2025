import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';

class ResultViewArgs {
  final VoiceModel voiceModel;
  final bool isNewPushed;

  ResultViewArgs({
    required this.voiceModel,
    this.isNewPushed = false,
  });
}
