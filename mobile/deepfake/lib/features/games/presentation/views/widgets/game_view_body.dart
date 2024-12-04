import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/sound_player_model.dart';
import '../../manager/playing/sound_player_cubit.dart';
import '../../manager/playing/sound_player_state.dart';

class GameViewBody extends StatelessWidget {
  const GameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SoundPlayerCubit>(
      create: (context) => SoundPlayerCubit(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppbar(),
          kSizedBox73,
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: CustomHeaderGameViewText(text: 'Score: 4/5'),
          ),
          Center(
            child: Column(
              children: [
                const CustomHeaderGameViewText(text: 'Round 0 of 5'),
                const SizedBox(height: 10),
                const CustomRegularGameViewText(
                    text: "Can you identify if this audio is real or fake?"),
                const SizedBox(height: 20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomGameButton(text: 'Real', color: Colors.green),
                    SizedBox(width: 20),
                    CustomGameButton(text: 'Fake', color: Colors.red),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Material(
                    color: Colors.transparent,
                    child: BlocBuilder<SoundPlayerCubit, SoundPlayerState>(
                      builder: (context, state) {
                        final cubit = context.read<SoundPlayerCubit>();
                        return SoundPlayer(
                          model: SoundPlayerModel(
                            currentTime: cubit.currentTime,
                            totalTime: cubit.totalTime,
                            progress: state is SoundPlayerProgress
                                ? state.progress
                                : 0.0,
                            isPlaying: state is SoundPlayerPlaying,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}