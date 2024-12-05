import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GameState {
  final int score;
  final int currentRound;
  final int totalRounds;
  final String feedback;
  final bool? isCorrect;
  final bool gameFinished;

  const GameState({
    required this.score,
    required this.currentRound,
    required this.totalRounds,
    required this.feedback,
    this.isCorrect,
    required this.gameFinished,
  });

  factory GameState.initial() {
    return const GameState(
      score: 0,
      currentRound: 0,
      totalRounds: 5,
      feedback: '',
      isCorrect: null,
      gameFinished: false,
    );
  }

  GameState copyWith({
    int? score,
    int? currentRound,
    int? totalRounds,
    String? feedback,
    bool? isCorrect,
    bool? gameFinished,
  }) {
    return GameState(
      score: score ?? this.score,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      feedback: feedback ?? this.feedback,
      isCorrect: isCorrect ?? this.isCorrect,
      gameFinished: gameFinished ?? this.gameFinished,
    );
  }
}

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