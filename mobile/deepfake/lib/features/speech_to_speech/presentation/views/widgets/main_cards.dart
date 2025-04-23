import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/upload_card.dart';
import 'package:flutter/material.dart';

class MainCards extends StatelessWidget {
  const MainCards({super.key, required this.characterId});
  final String characterId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: UploadCards(
        characterId: characterId,
      ),
    );
  }
}
