import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class SoundPlayer extends StatefulWidget {
  final String audioUrl;

  const SoundPlayer({
    Key? key,
    required this.audioUrl,
  }) : super(key: key);

  @override
  _SoundPlayerState createState() => _SoundPlayerState();
}

class _SoundPlayerState extends State<SoundPlayer> {
  late AudioPlayer _player;
  Duration _currentPosition = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isAudioLoaded = false;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _loadAudio();
  }


  // To fix the issue where setState was called after the widget was disposed
  void _loadAudio() async {
    try {
      await _player.setUrl(widget.audioUrl);
      _player.durationStream.listen((duration) {
        // Mounted means the widget is still active , so setState is only called if the widget is still mounted.
        if (mounted) {
          setState(() {
            _duration = duration ?? Duration.zero;
            _isAudioLoaded = true;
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
        if (state.processingState == ProcessingState.completed) {
          _player.seek(Duration.zero);
          _player.pause();
        }
      });
    } catch (e) {
      print('Error loading audio: $e');
    }
  }

  @override
  void didUpdateWidget(covariant SoundPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.audioUrl != widget.audioUrl) {
      _player.stop(); // Stop current audio playback
      _loadAudio(); // Load new audio for the updated round
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    return [duration.inMinutes, duration.inSeconds]
        .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
        .join(':');
  }

  void _togglePlayPause() {
    if (_player.playing) {
      _player.pause();
    } else {
      _player.play();
    }
  }

  @override
  Widget build(BuildContext context) {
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
            onPressed: () {
              // TODO: Implement volume control
            },
            icon: const Icon(
              Icons.volume_up,
              color: Colors.black,
            ),
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 1.0,
                child: Text("Speed 1x"),
              ),
              const PopupMenuItem(
                value: 1.5,
                child: Text("Speed 1.5x"),
              ),
              const PopupMenuItem(
                value: 2.0,
                child: Text("Speed 2x"),
              ),
            ],
            onSelected: _isAudioLoaded
                ? (double speed) {
              _player.setSpeed(speed);
            }
                : null,
            icon: const Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
    );
  }
}