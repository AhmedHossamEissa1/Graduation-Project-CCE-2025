abstract class SoundPlayerState {}

class SoundPlayerInitial extends SoundPlayerState {}

class SoundPlayerPlaying extends SoundPlayerState {}

class SoundPlayerPaused extends SoundPlayerState {}

class SoundPlayerProgress extends SoundPlayerState {
  final double progress;

  SoundPlayerProgress(this.progress);
}

class SoundPlayerError extends SoundPlayerState {
  final String errorMessage;

  SoundPlayerError(this.errorMessage);
}