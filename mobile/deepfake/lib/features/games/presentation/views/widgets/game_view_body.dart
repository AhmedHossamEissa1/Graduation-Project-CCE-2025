import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/feedback.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

import '../../manager/gaming/game_cubit.dart';
import '../../manager/gaming/game_state.dart';

class GameViewBody extends StatelessWidget {
  GameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => GameCubit(),
      child: BlocBuilder<GameCubit, GameState>(
        builder: (BuildContext context, GameState state) {
          final cubit = context.read<GameCubit>();
          bool isGameOver = state.gameFinished;

          // Adjust the displayed round to max 5
          int displayedRound = state.currentRound + 1 <= state.totalRounds
              ? state.currentRound + 1: state.totalRounds;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppbar(),
              kSizedBox73,
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomHeaderGameViewText(
                  text: 'Score: ${state.score}/${state.totalRounds}',
                ),
              ),
              Center(
                child: Column(
                  children: [
                    CustomHeaderGameViewText(
                      text: 'Round $displayedRound of ${state.totalRounds}',
                    ),
                    const SizedBox(height: 10),
                    const CustomRegularGameViewText(
                      text: "Can you identify if this audio is real or fake?",
                    ),
                    const SizedBox(height: 20),
                    // Display answer buttons if not game over
                    if (!isGameOver)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomGameButton(
                            text: 'Real',
                            color: Colors.green,
                            onPressed: () {
                              cubit.guess(true); // true for real
                            },
                          ),
                          const SizedBox(width: 20),
                          CustomGameButton(
                            text: 'Fake',
                            color: Colors.red,
                            onPressed: () {
                              cubit.guess(false); // false for fake
                            },
                          ),
                        ],
                      ),
                    // SoundPlayer Widget only visible if game is not over
                    if (!isGameOver)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Material(
                          color: Colors.transparent,
                          child: SoundPlayer(
                            audioUrl: state.audioUrl, // Pass the audio URL from state
                          ),
                        ),
                      ),
                    const SizedBox(height: 3),
                    // Use the FeedbackWidget for feedback and game over handling
                    FeedbackWidget(
                      state: state,
                      onRestart: cubit.resetGame,
                      onNextRound: () {
                        if (!state.gameFinished) {
                          cubit.emit(state.copyWith(feedback: '')); // Clear feedback for the next round as it is the resetting of the game
                        }
                        if(state.gameFinished) {
                          cubit.resetGame();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}