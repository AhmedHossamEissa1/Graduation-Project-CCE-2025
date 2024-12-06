import 'dart:async';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/play_audio.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioControls extends StatefulWidget {
  final String filePath;
  const AudioControls({super.key, required this.filePath});

  @override
  State<AudioControls> createState() => _AudioControlsState();
}

class _AudioControlsState extends State<AudioControls> {
  late AudioPlayer player;
  AudioService audioService = getIt.get<AudioService>();
  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  StreamSubscription<Duration>? positionSubscription;
  StreamSubscription<Duration?>? durationSubscription;
  StreamSubscription<PlayerState>? playerStateSubscription;

  @override
  void initState() {
    super.initState();
    initializePlayer();
  }

  void initializePlayer() async {
    player = AudioPlayer();
    audioService.setPlayer(player);
    // await player.setAsset("assets/voices/test.mp3");
    await player.setUrl(widget.filePath);

    positionSubscription = player.positionStream.listen((p) {
      if (mounted) {
        setState(() {
          position = p;
        });
      }
    });

    durationSubscription = player.durationStream.listen((d) {
      if (mounted) {
        setState(() {
          duration = d ?? Duration.zero;
        });
      }
    });

    playerStateSubscription = player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        if (mounted) {
          setState(() {
            position = Duration.zero;
          });
        }
        player.pause();
        player.seek(Duration.zero);
      }
    });
  }

  @override
  void dispose() {
    // Cancel all subscriptions to avoid setState being called after dispose
    positionSubscription?.cancel();
    durationSubscription?.cancel();
    playerStateSubscription?.cancel();
    player.dispose(); // Dispose of the player
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PlayAudio(
        duration: duration,
        position: position,
        player: player,
        audioService: audioService);
  }
}
