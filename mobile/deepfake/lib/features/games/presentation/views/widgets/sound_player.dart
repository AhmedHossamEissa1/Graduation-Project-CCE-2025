import 'package:flutter/material.dart';

class SoundPlayer extends StatelessWidget {
  final String currentTime;
  final String totalTime;
  final double progress;
  final VoidCallback onPlayPausePressed;
  final VoidCallback onVolumePressed;
  //final bool isPlaying;
   bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

   SoundPlayer({
    super.key,
    required this.currentTime,
    required this.totalTime,
    required this.progress,
    required this.onPlayPausePressed,
    required this.onVolumePressed,
    this.isPlaying = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.41 *2 , // 37% of screen width
      height: MediaQuery.of(context).size.height * 0.06, // 6% of screen height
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
            onPressed: onPlayPausePressed,
            icon: Icon(
              isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.black,
            ),
          ),
          Text(
            '$currentTime / $totalTime',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Slider(
              value: position.inSeconds.toDouble(),
              onChanged: (value) async{
                // Add logic for updating audio progress
              },
              min: 0.0,
              max: duration.inSeconds.toDouble(),
              activeColor: Colors.grey.shade700,
              inactiveColor: Colors.grey.shade400,
            ),
          ),
          IconButton(
            onPressed: onVolumePressed,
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