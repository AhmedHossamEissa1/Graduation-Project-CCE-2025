import 'package:deepfake/features/games/data/models/sound_player_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manager/playing/sound_player_cubit.dart';

class SoundPlayer extends StatelessWidget {
 final SoundPlayerModel model;

  const SoundPlayer({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SoundPlayerCubit>();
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
            onPressed: cubit.playPause ,
            icon: Icon(
              model.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.black,
            ),
          ),
          Text(
            '${model.currentTime} / ${model.totalTime}',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Slider(
              value: model.progress,
              onChanged: (value) {
                cubit.updateProgress(value); // Add logic for updating audio progress
              },
              min: 0.0,
              max: 1.0,
              activeColor: Colors.grey.shade700,
              inactiveColor: Colors.grey.shade400,
            ),
          ),
          IconButton(
            onPressed: cubit.updateVolume,
            icon: const Icon(
              Icons.volume_up,
              color: Colors.black,
            ),
          ),
          PopupMenuButton(
            onSelected: (value) {
              // Add logic for updating audio speed

            },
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
