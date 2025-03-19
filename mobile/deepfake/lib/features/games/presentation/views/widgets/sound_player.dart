import 'dart:convert';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:typed_data'; // Needed for Uint8List

// A default no-op callback
void _defaultOnLoadingChanged(bool _) {}

class SoundPlayer extends StatefulWidget {
  final String audioUrl;
  final ValueChanged<bool> onLoadingChanged;

  const SoundPlayer({
    Key? key,
    required this.audioUrl,
    this.onLoadingChanged = _defaultOnLoadingChanged,
  }) : super(key: key);

  @override
  _SoundPlayerState createState() => _SoundPlayerState();
}

class _SoundPlayerState extends State<SoundPlayer> {
  late AudioPlayer _player;
  Duration _currentPosition = Duration.zero;
  Duration _duration = Duration.zero;
  PlayerState? _playerState;

  // Volume variable from 0.0 (mute) to 1.0 (max)
  double _volume = 1.0;

  @override
  void initState() {
    super.initState();
    _player = getIt.get<AudioPlayer>();
    _initializeAudio();
  }

  void _initializeAudio() async {
    try {
      widget.onLoadingChanged(true);
      if (widget.audioUrl.startsWith('data:audio/wav;base64,')) {
        Uint8List audioData = base64Decode(widget.audioUrl.split(',')[1]);
        await _player.setAudioSource(
          AudioSource.uri(
            Uri.dataFromBytes(audioData, mimeType: 'audio/wav'),
          ),
        );
      } else if (widget.audioUrl.startsWith('data:audio/ogg;base64,')) {
        Uint8List audioData = base64Decode(widget.audioUrl.split(',')[1]);
        await _player.setAudioSource(
          AudioSource.uri(
            Uri.dataFromBytes(audioData, mimeType: 'audio/ogg'),
          ),
        );
      } else {
        await _player.setUrl(widget.audioUrl);
      }

      _player.durationStream.listen((duration) {
        if (mounted) {
          setState(() {
            _duration = duration ?? Duration.zero;
          });
        }
      });

      _player.positionStream.listen((position) {
        if (mounted) {
          setState(() {
            _currentPosition = position;
          });
        }
      });

      _player.playerStateStream.listen((state) {
        if (mounted) {
          setState(() {
            _playerState = state;
          });

          if (state.processingState == ProcessingState.completed) {
            _player.seek(Duration.zero);
            _player.pause();
          }
        }
      });

      widget.onLoadingChanged(false);
    } catch (e) {
      print('Audio initialization error: $e');
      widget.onLoadingChanged(false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading audio: $e')),
        );
      }
    } finally {
      Future.delayed(const Duration(milliseconds: 500), () {
        widget.onLoadingChanged(false);
      });
    }
  }

  @override
  void didUpdateWidget(covariant SoundPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.audioUrl != widget.audioUrl) {
      _player.stop();
      _initializeAudio();
    }
  }

  @override
  void dispose() {
    // _player.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    return [duration.inMinutes, duration.inSeconds]
        .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
        .join(':');
  }

  bool get _isLoading =>
      _playerState == null ||
      _playerState!.processingState == ProcessingState.loading;

  bool get _isAudioLoaded =>
      _playerState != null &&
      _playerState!.processingState != ProcessingState.loading;

  void _togglePlayPause() {
    if (_player.playing) {
      _player.pause();
    } else {
      _player.play();
    }
  }

  void _showVolumeDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          // Remove title and actions for a minimal look.
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return SizedBox(
                height: 50, // Adjust the height as needed.
                child: Slider(
                  value: _volume,
                  min: 0.0,
                  max: 1.0,
                  onChanged: (newVolume) {
                    setStateDialog(() {
                      _volume = newVolume;
                    });
                    _player.setVolume(newVolume);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.audioUrl.isEmpty) {
      return const SizedBox.shrink();
    }
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade700),
        ),
      );
    }

    return Container(
      width: MediaQuery.of(context).size.width * 0.82,
      height: MediaQuery.of(context).size.height * 0.06,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _isAudioLoaded ? _togglePlayPause : null,
            icon: Icon(
              _player.playing ? Icons.pause : Icons.play_arrow,
              color: _isAudioLoaded ? Colors.black : Colors.grey,
            ),
          ),
          Text(
            '${_formatDuration(_currentPosition)} / ${_formatDuration(_duration)}',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Slider(
              value: _currentPosition.inSeconds.toDouble(),
              min: 0.0,
              max: _duration.inSeconds.toDouble(),
              onChanged: _isAudioLoaded
                  ? (value) {
                      _player.seek(Duration(seconds: value.toInt()));
                    }
                  : null,
              activeColor: Colors.grey.shade700,
              inactiveColor: Colors.grey.shade400,
            ),
          ),
          IconButton(
            onPressed: _showVolumeDialog,
            icon: const Icon(
              Icons.volume_up,
              color: Colors.black,
            ),
          ),
          // The speed control popup is commented out here.
          // Uncomment and use if needed.
          // PopupMenuButton<double>(
          //   itemBuilder: (context) => [
          //     const PopupMenuItem(
          //       value: 1.0,
          //       child: Text("Speed 1x"),
          //     ),
          //     const PopupMenuItem(
          //       value: 1.5,
          //       child: Text("Speed 1.5x"),
          //     ),
          //     const PopupMenuItem(
          //       value: 2.0,
          //       child: Text("Speed 2x"),
          //     ),
          //   ],
          //   onSelected: _isAudioLoaded
          //       ? (double speed) {
          //           _player.setSpeed(speed);
          //         }
          //       : null,
          //   icon: const Icon(Icons.more_vert, color: Colors.black),
          // ),
        ],
      ),
    );
  }
}
