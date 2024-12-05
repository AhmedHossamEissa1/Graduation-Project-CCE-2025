import 'dart:developer';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'sound_player_state.dart';

class SoundPlayerCubit extends Cubit<SoundPlayerState> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Audio playback properties
  String currentTime = '0:00';
  String totalTime = '0:00';
  double _currentVolume = 1.0;
  double _currentPlaybackRate = 1.0;
  String? _currentAudioSource;

  SoundPlayerCubit() : super(SoundPlayerInitial()) {
    _initializeAudioPlayerListeners();
  }

  void _initializeAudioPlayerListeners() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      log('Player state changed: $state');
      if (!isClosed) {
        switch (state) {
          case PlayerState.playing:
            emit(SoundPlayerPlaying());
            break;
          case PlayerState.paused:
            emit(SoundPlayerPaused());
            break;
          case PlayerState.stopped:
          case PlayerState.completed:
          default:
            emit(SoundPlayerInitial());
        }
      }
    });

    _audioPlayer.onPositionChanged.listen((duration) async {
      if (!isClosed) {
        currentTime = _formatDuration(duration);
        final progress = await _calculateProgress(duration);
        emit(SoundPlayerProgress(progress));
      }
    });

    _audioPlayer.onDurationChanged.listen((duration) {
      if (!isClosed) {
        totalTime = _formatDuration(duration);
      }
    });
  }

  // Set and play audio source
  Future<void> setAudioSource(String url) async {
    try {
      // Check if asset exists
      bool assetExists = await _checkAssetExists(url);
      if (!assetExists) {
        emit(SoundPlayerError('Asset not found: $url'));
        return;
      }

      log('Attempting to set audio source: $url');
      Source audioSource = AssetSource(url); // Remove 'assets/' prefix

      log('Loading asset: $url');
      _currentAudioSource = url;
      await _audioPlayer.setSource(AssetSource(url));
      await _audioPlayer.play(audioSource);

      log('Audio source set and playing successfully');
      emit(SoundPlayerPlaying());
    } catch (e) {
      log('Error setting audio source: $e',
          name: 'SoundPlayerCubit',
          error: e,
          stackTrace: StackTrace.current);
      emit(SoundPlayerError('Failed to load audio: $e'));
    }
  }

  // Play/Pause toggle
  void playPause() {
    if (state is SoundPlayerPlaying) {
      _audioPlayer.pause();
    } else if (_currentAudioSource != null) {
      _audioPlayer.resume();
    }
  }

  // Volume control
  void updateVolume() {
    // Cycle through volume levels
    if (_currentVolume == 1.0) {
      _currentVolume = 0.5;
    } else if (_currentVolume == 0.5) {
      _currentVolume = 0.0;
    } else {
      _currentVolume = 1.0;
    }

    _audioPlayer.setVolume(_currentVolume);
  }

  // Playback speed control
  void updatePlaybackSpeed() {
    // Cycle through playback speeds
    if (_currentPlaybackRate == 1.0) {
      _currentPlaybackRate = 1.5;
    } else if (_currentPlaybackRate == 1.5) {
      _currentPlaybackRate = 2.0;
    } else {
      _currentPlaybackRate = 1.0;
    }

    _audioPlayer.setPlaybackRate(_currentPlaybackRate);
  }

  // Progress update
  void updateProgress(double progress) async {
    final duration = await _audioPlayer.getDuration();
    if (duration != null) {
      final position = Duration(seconds: (progress * duration.inSeconds).toInt());
      _audioPlayer.seek(position);
      emit(SoundPlayerProgress(progress));
    }
  }

  // Asset existence check
  Future<bool> _checkAssetExists(String url) async {
    try {
      await rootBundle.load(url);
      log('Asset exists: $url');
      return true;
    } catch (e) {
      log('Asset does not exist: $url');
      return false;
    }
  }

  // Progress calculation
  Future<double> _calculateProgress(Duration position) async {
    final duration = await _audioPlayer.getDuration();
    if (duration != null) {
      return position.inSeconds / duration.inSeconds;
    }
    return 0.0;
  }

  // Duration formatting
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  // Getters for current state
  double get currentVolume => _currentVolume;
  double get currentPlaybackRate => _currentPlaybackRate;

  // Cleanup
  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
