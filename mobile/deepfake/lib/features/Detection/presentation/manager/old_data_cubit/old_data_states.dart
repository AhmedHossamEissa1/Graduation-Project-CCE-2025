class UserAudioState {
  final bool isLoading;
  final List<Map<String, dynamic>> audios;
  final String? errorMessage;

  UserAudioState({
    required this.isLoading,
    required this.audios,
    this.errorMessage,
  });

  factory UserAudioState.initial() => UserAudioState(
        isLoading: false,
        audios: [],
        errorMessage: null,
      );

  UserAudioState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? audios,
    String? errorMessage,
  }) {
    return UserAudioState(
      isLoading: isLoading ?? this.isLoading,
      audios: audios ?? this.audios,
      errorMessage: errorMessage,
    );
  }
}
