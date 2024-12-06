import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_state.dart';


class GameCubit extends Cubit<GameState> {
  final Random _random = Random();

  final List<String> audioUrls = [
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
  ];

  GameCubit() : super(GameState.initial()) {
    emit(state.copyWith(audioUrl: audioUrls.first));
  }

  void guess(bool isReal) {
    if (state.isLoading) return; // Prevent guessing if audio is loading

    final correctAnswer = true;
    final isCorrect = (isReal == correctAnswer);
    final nextRound = state.currentRound + 1;
    bool gameFinished = nextRound >= audioUrls.length;

    final newState = state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect ? "Correct!" : "Incorrect!",
      score: isCorrect ? state.score + 1 : state.score,
      currentRound: nextRound,
      audioUrl: !gameFinished && nextRound < audioUrls.length
          ? audioUrls[nextRound]
          : '',
      gameFinished: gameFinished,
    );

    emit(newState);
  }

  void resetGame() {
    emit(GameState.initial().copyWith(audioUrl: audioUrls.first));
  }

  void setLoading(bool isLoading) {
    emit(state.copyWith(isLoading: isLoading));
  }
}