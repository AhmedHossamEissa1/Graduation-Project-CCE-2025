import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_play_pause.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class PlayAudio extends StatelessWidget {
  const PlayAudio({
    super.key,
    required this.duration,
    required this.position,
    required this.player,
    required this.audioService,
  });

  final Duration duration;
  final Duration position;
  final AudioPlayer player;
  final AudioService audioService;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.white,
                    inactiveTrackColor: Colors.grey.shade800,
                    thumbColor: Colors.white,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                    trackHeight: 5,
                  ),
                  child: Slider(
                    min: 0.0,
                    max: duration.inSeconds.toDouble(),
                    value: position.inSeconds.toDouble(),
                    onChanged: (value) {
                      player.seek(Duration(seconds: value.toInt()));
                    },
                  ),
                ),
              ),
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
          ),
          IconButton(
            icon: (player.playing
                ? const AudioPlayPause(
                    icon: Assets.assetsImagesSpeechPause,
                  )
                : const AudioPlayPause(
                    icon: Assets.assetsImagesSpeechPlayAudio,
                  )),
            onPressed: audioService.handlePlayPause,
          ),
        ],
      ),
    );
  }
}
