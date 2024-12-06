import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class SpeedAudio extends StatefulWidget {
  const SpeedAudio({
    super.key,
    required this.player,
  });

  final AudioPlayer player;

  @override
  State<SpeedAudio> createState() => _SpeedAudioState();
}

class _SpeedAudioState extends State<SpeedAudio> {
  double speed = 1;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: const ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(kPrimaryColor),
      ),
      onPressed: () {
        widget.player.setSpeed(1.0);
        speed += 0.5;
        speed = speed > 2 ? 1 : speed;
        setState(() {
          widget.player.setSpeed(speed);
        });
      },
      child: Text(
        "${speed}x",
        style: Styles.textStyle16.copyWith(color: Colors.black),
      ),
    );
  }
}
