import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Import necessary local files
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';

// Import sound player related files
import 'package:deepfake/features/games/data/models/sound_player_model.dart';
import 'package:deepfake/features/games/presentation/manager/playing/sound_player_cubit.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';

import '../../manager/playing/sound_player_state.dart';

class GameViewBody extends StatelessWidget {
  const GameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SoundPlayerCubit>(
      create: (context) => SoundPlayerCubit(),
      child: Builder(
        builder: (context) {
          // Load audio after widget is built
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // Ensure the path matches your project structure
            context.read<SoundPlayerCubit>().setAudioSource('assets/voices/test/test.ogg');
          });

          return BlocConsumer<SoundPlayerCubit, SoundPlayerState>(
            listener: (context, state) {
              // Handle any specific state changes or errors
              if (state is SoundPlayerError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              final cubit = context.read<SoundPlayerCubit>();

              return Column(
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
                          text: "Can you identify if this audio is real or fake?",
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomGameButton(
                              text: 'Real',
                              color: Colors.green,
//onPressed: () {
                                // Add logic for selecting 'Real'
                          //    },
                            ),
                            const SizedBox(width: 20),
                            CustomGameButton(
                              text: 'Fake',
                              color: Colors.red,
                             // onPressed: () {
                                // Add logic for selecting 'Fake'
                             // },

                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Material(
                            color: Colors.transparent,
                            child: SoundPlayer(
                              model: SoundPlayerModel(
                                currentTime: cubit.currentTime,
                                totalTime: cubit.totalTime,
                                progress: state is SoundPlayerProgress
                                    ? state.progress
                                    : 0.0,
                                isPlaying: state is SoundPlayerPlaying,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}