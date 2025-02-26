import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioFileWidget extends StatefulWidget {
  final String audioName;
  final String timestamp;
  final bool isFake;
  final String audioUrl; // File path for the audio
  final void Function()? onPressed;

  const AudioFileWidget({
    Key? key,
    required this.audioName,
    required this.timestamp,
    required this.isFake,
    required this.audioUrl,
    this.onPressed,
  }) : super(key: key);

  @override
  _AudioFileWidgetState createState() => _AudioFileWidgetState();
}

class _AudioFileWidgetState extends State<AudioFileWidget> {
  late AudioPlayer _player;
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _player = getIt.get<AudioPlayer>();
    _initializeAudio();
  }

  void _initializeAudio() async {
    try {
      await _player.setFilePath(widget.audioUrl);

      _player.durationStream.listen((duration) {
        if (mounted) {
          setState(() => _duration = duration ?? Duration.zero);
        }
      });

      _player.positionStream.listen((position) {
        if (mounted) {
          setState(() => _currentPosition = position);
        }
      });

      _player.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          _player.seek(Duration.zero);
          _player.pause();
          setState(() => _isPlaying = false);
        }
      });

      setState(() => _isInitialized = true);
    } catch (e) {
      print('Error loading audio: $e');
    }
  }

  void _togglePlayPause() {
    if (!_isInitialized) return;

    if (_isPlaying) {
      _player.pause();
    } else {
      _player.play();
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  @override
  void dispose() {
    // _player.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    var iconButton = IconButton(
      color: Colors.black54,
      onPressed: widget.onPressed,
      icon: Icon(Icons.delete),
    );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: widget.isFake ? Colors.red.shade100 : Colors.green.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _togglePlayPause,
                icon: Icon(
                  _isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  size: 32,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.audioName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: widget.isFake ? Colors.red : Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  widget.isFake ? S.of(context).fake : S.of(context).reel,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 10),
              iconButton,
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _currentPosition.inSeconds.toDouble(),
                  min: 0.0,
                  max: _duration.inSeconds.toDouble(),
                  onChanged: _isInitialized
                      ? (value) {
                          _player.seek(Duration(seconds: value.toInt()));
                        }
                      : null,
                  activeColor: Colors.grey.shade700,
                  inactiveColor: Colors.grey.shade400,
                ),
              ),
              Text(
                '${_formatDuration(_currentPosition)} / ${_formatDuration(_duration)}',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            widget.timestamp,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
