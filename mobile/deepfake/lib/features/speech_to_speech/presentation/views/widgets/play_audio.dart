import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_play_pause.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/download_audio.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/sound_time.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/speed_audio.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class PlayAudio extends StatelessWidget {
  const PlayAudio(
      {super.key,
      required this.duration,
      required this.position,
      required this.player,
      required this.audioService,
      this.voiceModel});

  final Duration duration;
  final Duration position;
  final AudioPlayer player;
  final AudioService audioService;
  final VoiceModel? voiceModel;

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
              SpeedAudio(player: player),
            ],
          ),
          SoundTime(
              audioService: audioService,
              position: position,
              duration: duration),
          kSizedBox16,
          kSizedBox16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
              DownloadAudio(
                voiceModel: voiceModel!,
              )
            ],
          ),
        ],
      ),
    );
  }
}
