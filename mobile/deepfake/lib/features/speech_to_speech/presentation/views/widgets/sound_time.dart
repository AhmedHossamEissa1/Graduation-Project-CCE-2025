import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

class SoundTime extends StatelessWidget {
  const SoundTime({
    super.key,
    required this.audioService,
    required this.position,
    required this.duration,
  });

  final AudioService audioService;
  final Duration position;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          audioService.formatDuration(position),
          style: Styles.textStyle16Regular,
        ),
        Text(
          "/",
          style: Styles.textStyle16Regular.copyWith(color: Colors.grey),
        ),
        Text(
          audioService.formatDuration(duration),
          style: Styles.textStyle16Regular.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
