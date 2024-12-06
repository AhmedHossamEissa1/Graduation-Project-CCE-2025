import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_state.dart';


class GameCubit extends Cubit<GameState> {
  final Random _random = Random();

  // List of audio URLs for each round
  final List<String> audioUrls = [
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', // Example 1
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3', // Example 2
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3', // Example 3
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3', // Example 4
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3', // Example 5
    // Add more URLs if needed
  ];

  GameCubit() : super(GameState.initial()) {
    // Ensure initial audio URL is set
    emit(state.copyWith(audioUrl: audioUrls.first));
  }

  void guess(bool isReal) {
    // Randomly determine if the audio is real or fake
    //final correctAnswer = _random.nextBool();
    final correctAnswer = true;
    final isCorrect = (isReal == correctAnswer);

    // Prepare for next round
    final nextRound = state.currentRound + 1;

    // Check if game is finished
    // bool gameFinished = nextRound >= state.totalRounds;
    bool gameFinished = nextRound >= audioUrls.length;

    final newState = state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect ? "Correct!" : "Incorrect!",
      score: isCorrect ? state.score + 1 : state.score,
      currentRound: nextRound,
      audioUrl: !gameFinished && nextRound < audioUrls.length
          ? audioUrls[nextRound]
          : '', // Next audio URL or empty if finished
      gameFinished: gameFinished,
    );

    emit(newState);
  }

  void resetGame() {
    print('Game Reset');
    emit(GameState.initial().copyWith(audioUrl: audioUrls.first
    ));
  }
}