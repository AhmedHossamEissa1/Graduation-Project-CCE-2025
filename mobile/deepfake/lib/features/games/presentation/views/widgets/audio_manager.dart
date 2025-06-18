// import 'package:deepfake/core/dependency_injection/service_locator.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:flutter/material.dart';

// class AudioManager {
//   final AudioPlayer _player = getIt.get<AudioPlayer>();
//   final ValueChanged<bool> onLoadingChanged;

//   Duration _currentPosition = Duration.zero;
//   Duration _duration = Duration.zero;
//   PlayerState? _playerState;

//   Function(Duration)? onPositionChanged;
//   Function(Duration)? onDurationChanged;
//   Function(PlayerState)? onPlayerStateChanged;

//   AudioManager({required this.onLoadingChanged});

//   Future<void> initialize(String audioUrl) async {
//     try {
//       onLoadingChanged(true);
//       await _player.setUrl(audioUrl);
//       _subscribeToStreams();
//       onLoadingChanged(false);
//     } catch (e) {
//       debugPrint('Audio initialization error: $e');
//       onLoadingChanged(false);
//     }
//   }

//   void _subscribeToStreams() {
//     _player.durationStream.listen((duration) {
//       _duration = duration ?? Duration.zero;
//       onDurationChanged?.call(_duration);
//     });

//     _player.positionStream.listen((position) {
//       _currentPosition = position;
//       onPositionChanged?.call(_currentPosition);
//     });

//     _player.playerStateStream.listen((state) {
//       _playerState = state;
//       onPlayerStateChanged?.call(_playerState!);
//       if (state.processingState == ProcessingState.completed) {
//         _player.seek(Duration.zero);
//         _player.pause();
//       }
//     });
//   }

//   void playPause() {
//     _player.playing ? _player.pause() : _player.play();
//   }

//   void seek(Duration position) {
//     _player.seek(position);
//   }

//   void setSpeed(double speed) {
//     _player.setSpeed(speed);
//   }

//   bool get isPlaying => _player.playing;
//   bool get isLoading =>
//       _playerState == null ||
//       _playerState!.processingState == ProcessingState.loading;
//   bool get isAudioLoaded =>
//       _playerState != null &&
//       _playerState!.processingState != ProcessingState.loading;

//   Duration get currentPosition => _currentPosition;
//   Duration get duration => _duration;

//   void dispose() {
//     // _player.dispose();
//   }
// }
