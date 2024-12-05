import 'game_cubit.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class GameState {
  final int score;
  final int currentRound;
  final int totalRounds;
  final String feedback;
  final String audioUrl;
  final bool? isCorrect;
  final bool gameFinished;

  const GameState({
    required this.score,
    required this.currentRound,
    required this.totalRounds,
    required this.feedback,
    required this.audioUrl,
    this.isCorrect,
    required this.gameFinished,
  });

  factory GameState.initial() {
    return const GameState(
      score: 0,
      currentRound: 0,
      totalRounds: 5, // Setting total rounds
      feedback: '',
      isCorrect: null,
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', // Set default valid URL
      gameFinished: false,
    );
  }

  GameState copyWith({
    int? score,
    int? currentRound,
    int? totalRounds,
    String? feedback,
    String? audioUrl,
    bool? isCorrect,
    bool? gameFinished,
  }) {
    return GameState(
      score: score ?? this.score,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      feedback: feedback ?? this.feedback,
      isCorrect: isCorrect ?? this.isCorrect,
      audioUrl: audioUrl ?? this.audioUrl, // Update audio URL
      gameFinished: gameFinished ?? this.gameFinished,
    );
  }
}
