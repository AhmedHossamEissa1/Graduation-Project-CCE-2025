import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class SoundPlayer extends StatefulWidget {
  final String audioUrl;

  const SoundPlayer({
    super.key,
    required this.audioUrl,
  });

  @override
  _SoundPlayerState createState() => _SoundPlayerState();
}

class _SoundPlayerState extends State<SoundPlayer> {
  late AudioPlayer player;
  Duration cuurentPosition = Duration.zero;
  Duration duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();

    // Set up audio source
    player.setUrl(widget.audioUrl).then((_) {
      setState(() {
        duration = player.duration ?? Duration.zero;
      });
    });

    // Listen to position updates
    player.positionStream.listen((p) {
      setState(() {
        cuurentPosition = p;
      });
    });

    // Listen to duration updates for the end of playback
    player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        setState(() {
          cuurentPosition = Duration.zero;
        });
        player.seek(Duration.zero);
        player.pause(); // Ensures playback does not auto-repeat
      }
    });

  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    // Format duration as mm:ss
    return [d.inMinutes.remainder(60), d.inSeconds.remainder(60)]
        .map((seg) => seg.toString().padLeft(2, '0'))
        .join(':');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.41 * 2, // double the width of the CustomGameButton
      height: MediaQuery.of(context).size.height * 0.06,  // 6% of screen height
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
            onPressed: () {
              if (player.playing) {
                player.pause();
              } else {
                player.play();
              }
            },
            icon: Icon(
              player.playing ? Icons.pause : Icons.play_arrow,
              color: Colors.black,
            ),
          ),
          Text(
            '${_formatDuration(cuurentPosition)} / ${_formatDuration(duration)}',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Slider(
              value: cuurentPosition.inSeconds.toDouble(),
              onChanged: (value) {
                player.seek(Duration(seconds: value.toInt()));
                if (value == duration.inSeconds) {
                  player.pause();
                  cuurentPosition = Duration.zero;
                }
              },
              min: 0.0,
              max: duration.inSeconds.toDouble(),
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
              const PopupMenuItem(child: Text("Speed 1x")),
              const PopupMenuItem(child: Text("Speed 1.5x")),
              const PopupMenuItem(child: Text("Speed 2x")),
            ],
            icon: const Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
    );
  }
}