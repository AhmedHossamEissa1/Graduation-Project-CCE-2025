
import 'package:flutter/material.dart';

class SoundPlayerModel {
  final String currentTime;
  final String totalTime;
  final double progress;
  final VoidCallback onPlayPausePressed;
  final VoidCallback onVolumePressed;
  final bool isPlaying;

  SoundPlayerModel({
    required this.currentTime,
    required this.totalTime,
    required this.progress,
    required this.onPlayPausePressed,
    required this.onVolumePressed,
    this.isPlaying = false,
  });
}