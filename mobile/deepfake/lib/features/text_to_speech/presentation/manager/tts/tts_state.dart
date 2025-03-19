class TtsState {
  final int score;
  final int currentRound;
  final int totalRounds;
  final String feedback;
  final String audioUrl;
  final bool? isCorrect;
  final bool gameFinished;
  final bool isLoading;
  final bool? correctAnswer;
  final String? errorMessage;

  const TtsState({
    required this.score,
    required this.currentRound,
    required this.totalRounds,
    required this.feedback,
    required this.audioUrl,
    this.isCorrect,
    required this.gameFinished,
    required this.isLoading,
    this.correctAnswer,
    this.errorMessage,
  });

  factory TtsState.initial() {
    return const TtsState(
      score: 0,
      currentRound: 0,
      totalRounds: 5,
      feedback: '',
      isCorrect: null,
      audioUrl: '',
      gameFinished: false,
      isLoading: false,
      correctAnswer: null,
      errorMessage: null,
    );
  }

  TtsState copyWith({
    int? score,
    int? currentRound,
    int? totalRounds,
    String? feedback,
    String? audioUrl,
    bool? isCorrect,
    bool? gameFinished,
    bool? isLoading,
    bool? correctAnswer,
    String? errorMessage,
  }) {
    return TtsState(
      score: score ?? this.score,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      feedback: feedback ?? this.feedback,
      isCorrect: isCorrect ?? this.isCorrect,
      audioUrl: audioUrl ?? this.audioUrl,
      gameFinished: gameFinished ?? this.gameFinished,
      isLoading: isLoading ?? this.isLoading,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
