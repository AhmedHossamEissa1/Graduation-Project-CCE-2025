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
    'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
    // Add more URLs as needed
  ];

  GameCubit() : super(GameState.initial());

  void guess(bool isReal) {
   // print('Guess method called: $isReal'); // Using print for guaranteed console output

    final correctAnswer = _random.nextBool();
    final isCorrect = (isReal == correctAnswer);

    // Get the current audio URL based on the current round
    final currentAudioUrl = audioUrls[state.currentRound];

  //  print('Correct Answer: $correctAnswer, User Guess: $isReal');

    final newState = state.copyWith(
      isCorrect: isCorrect,
      feedback: isCorrect
          ? "Correct ! "
          : "Incorrect !",
      // Update score and round
      score: isCorrect ? state.score + 1 : state.score,
      currentRound: state.currentRound + 1,
      audioUrl: currentAudioUrl,
    );

    //print('New Score: ${newState.score}, Round: ${newState.currentRound}');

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