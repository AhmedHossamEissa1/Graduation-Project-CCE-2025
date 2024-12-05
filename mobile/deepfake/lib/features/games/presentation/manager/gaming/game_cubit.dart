import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_state.dart';


class GameCubit extends Cubit<GameState> {
  final Random _random = Random();

  GameCubit() : super(GameState.initial());

  void guess(bool isReal) {
    print('Guess method called: $isReal'); // Using print for guaranteed console output

    final correctAnswer = _random.nextBool();
    final isCorrect = (isReal == correctAnswer);

    print('Correct Answer: $correctAnswer, User Guess: $isReal');

    final newState = state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect
          ? "Correct! Good job identifying the audio."
          : "Incorrect! That wasn't the right classification.",
      score: isCorrect ? state.score + 1 : state.score,
      currentRound: state.currentRound + 1,
    );

    print('New Score: ${newState.score}, Round: ${newState.currentRound}');

    emit(newState);

    // Check for game finished after updating round
    if (newState.currentRound >= state.totalRounds) {
      emit(newState.copyWith(gameFinished: true));
    }
  }

  void resetGame() {
    print('Game Reset');
    emit(GameState.initial());
  }
}