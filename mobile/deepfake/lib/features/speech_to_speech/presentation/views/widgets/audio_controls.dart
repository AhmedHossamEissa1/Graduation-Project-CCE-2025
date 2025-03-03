import 'dart:async';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/play_audio.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

class AudioControls extends StatefulWidget {
  final VoiceModel voiceModel;
  const AudioControls({
    super.key,
    required this.voiceModel, this.isNewPushed,
  });
final bool? isNewPushed;
  @override
  State<AudioControls> createState() => _AudioControlsState();
}

class _AudioControlsState extends State<AudioControls>
    with WidgetsBindingObserver {
  late AudioPlayer player;
  AudioService audioService = getIt.get<AudioService>();
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  bool isLoading = true;
  String? errorMessage;
  bool isAudioVisible = true;

  StreamSubscription<Duration>? positionSubscription;
  StreamSubscription<Duration?>? durationSubscription;
  StreamSubscription<PlayerState>? playerStateSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    initializePlayer();
  }

  void toggleAudioCardVisibility() {
    setState(() {
      isAudioVisible = !isAudioVisible;
    });
  }

  void initializePlayer() async {
    player = getIt.get<AudioPlayer>();
    audioService.setPlayer(player);

    try {
      // Set up all the listeners first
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

      // Now load the audio with error handling
      await player.setAudioSource(
        AudioSource.uri(
          Uri.parse(widget.voiceModel.path),
          tag: MediaItem(
            
            id: '1',
            title: _extractFileNameFromPath(widget.voiceModel.path),
          ),
        ),
      );

      // Extract metadata after successful loading
      // _extractMetadata();

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error initializing player: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = "Could not load audio: ${e.toString()}";
        });
      }
    }
  }

  // void _extractMetadata() {
  //   // Try to get metadata from the currently loaded media
  //   final currentItem = player.sequenceState?.currentSource?.tag as MediaItem?;

  //   if (currentItem != null && currentItem.title.isNotEmpty) {
  //     setState(() {
  //       audioTitle = currentItem.title;
  //     });
  //   } else {
  //     // Fallback: extract filename from path
  //     setState(() {
  //       audioTitle = _extractFileNameFromPath(widget.filePath);
  //     });
  //   }
  // }

  String _extractFileNameFromPath(String path) {
    // Extract filename from URL or file path
    final uri = Uri.parse(path);
    final pathSegments = uri.pathSegments;
    if (pathSegments.isNotEmpty) {
      return pathSegments.last.split('.').first;
    }
    return "Audio";
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      player.pause();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    positionSubscription?.cancel();
    durationSubscription?.cancel();
    playerStateSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            errorMessage!,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Column(
      children: [
        Visibility(
          visible: isAudioVisible,
          child: AudioCard(
            isNewPushed: widget.isNewPushed,
            voiceModel: widget.voiceModel,
            onclose: (value) {
              setState(() {
                isAudioVisible = value;
              });
            },
            title: widget.voiceModel.title,
          ),
        ),
        kSizedBox16,
        kSizedBox16,
        kSizedBox16,
        PlayAudio(
          duration: duration,
          position: position,
          player: player,
          audioService: audioService,
          voiceModel: widget.voiceModel,
        ),
      ],
    );
  }
}
