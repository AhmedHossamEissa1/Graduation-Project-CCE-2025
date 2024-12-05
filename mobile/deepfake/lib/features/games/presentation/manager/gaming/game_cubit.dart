import 'package:flutter_bloc/flutter_bloc.dart';

part 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit() : super(GameState.initial());

  void guess(bool isReal) {
    // Dummy logic: Assume even rounds are real, odd rounds are fake
    final correctAnswer = state.currentRound % 2 == 0;
    final isCorrect = isReal == correctAnswer;

    emit(state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect
          ? "Correct! The audio is authentic."
          : "Incorrect! The audio is fake.",
      score: isCorrect ? state.score + 1 : state.score,
    ));

    // Automatically move to the next round after 2 seconds unless it's the last round
    if (state.currentRound < state.totalRounds - 1) {
      Future.delayed(Duration(seconds: 2), () {
        nextRound();
      });
    } else {
      Future.delayed(Duration(seconds: 2), () {
        emit(state.copyWith(gameFinished: true));
      });
    }
  }

  void nextRound() {
    emit(state.copyWith(
      currentRound: state.currentRound + 1,
      feedback: '',
    ));
  }

  void resetGame() {
    emit(GameState.initial());
  }
}
