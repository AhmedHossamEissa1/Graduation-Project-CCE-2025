part of 'game_cubit.dart';

class GameState {
  final int score;
  final int currentRound;
  final int totalRounds;
  final String feedback;
  final bool isCorrect;
  final bool gameFinished;

  GameState({
    required this.score,
    required this.currentRound,
    required this.totalRounds,
    required this.feedback,
    required this.isCorrect,
    required this.gameFinished,
  });

  factory GameState.initial() {
    return GameState(
      score: 0,
      currentRound: 0,
      totalRounds: 5,
      feedback: '',
      isCorrect: false,
      gameFinished: false,
    );
  }

  GameState copyWith({
    int? score,
    int? currentRound,
    String? feedback,
    bool? isCorrect,
    bool? gameFinished,
  }) {
    return GameState(
      score: score ?? this.score,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds,
      feedback: feedback ?? this.feedback,
      isCorrect: isCorrect ?? this.isCorrect,
      gameFinished: gameFinished ?? this.gameFinished,
    );
  }
}
