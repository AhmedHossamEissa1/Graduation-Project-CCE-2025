class TtsState {
  final bool isLoading;
  final String? errorMessage;
  final String audioUrl;

  const TtsState({
    required this.isLoading,
    required this.audioUrl,
    this.errorMessage,
  });

  factory TtsState.initial() {
    return const TtsState(
      isLoading: false,
      audioUrl: '',
      errorMessage: null,
    );
  }

  TtsState copyWith({
    bool? isLoading,
    String? audioUrl,
    String? errorMessage,
  }) {
    return TtsState(
      isLoading: isLoading ?? this.isLoading,
      audioUrl: audioUrl ?? this.audioUrl,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
