import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/feedback.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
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

          int displayedRound = state.currentRound + 1 <= state.totalRounds
              ? state.currentRound + 1
              : state.totalRounds;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppbar(),
              kSizedBox73,
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomHeaderGameViewText(
                  text: S.of(context).scoreText(
                    state.score.toString(),
                    state.totalRounds.toString(),
                  ),
                ),
              ),
              Center(
                child: Column(
                  children: [
                    CustomHeaderGameViewText(
                      text: S.of(context).roundText(
                        displayedRound.toString(),
                        state.totalRounds.toString(),
                      ),
                    ),
                    const SizedBox(height: 10),
                     CustomRegularGameViewText(
                      //text: "Can you identify if this audio is real or fake?",
                      text: S.of(context).canyouidentifyifthisaudioisrealorfake,
                    ),
                    const SizedBox(height: 20),
                    if (!isGameOver)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomGameButton(
                          //  text: 'Real',
                            text: S.of(context).realButton,
                            color: Colors.green,
                            onPressed: state.isLoading
                                ? null
                                : () {
                                    cubit.guess(true);
                                  },
                          ),
                          const SizedBox(width: 20),
                          CustomGameButton(
                            //text: 'Fake',
                            text: S.of(context).fakeButton,
                            color: Colors.red,
                            onPressed: state.isLoading
                                ? null
                                : () {
                                    cubit.guess(false);
                                  },
                          ),
                        ],
                      ),
                    if (!isGameOver && state.audioUrl.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Material(
                          color: Colors.transparent,
                          child: SoundPlayer(
                            audioUrl: state.audioUrl,
                            onLoadingChanged: (isLoading) {
                              context.read<GameCubit>().setLoading(isLoading);
                            },
                          )
                        ),
                      ),
                    const SizedBox(height: 6),
                    FeedbackWidget(
                      state: state,
                      onRestart: cubit.resetGame,
                      onNextRound: () {
                        if (!state.gameFinished) {
                          cubit.emit(state.copyWith(feedback: ''));
                        }
                        if (state.gameFinished) {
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
