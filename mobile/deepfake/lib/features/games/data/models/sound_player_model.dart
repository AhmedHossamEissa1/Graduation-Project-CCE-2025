
class SoundPlayerModel {
  final String currentTime;
  final String totalTime;
  final double progress;
  final bool isPlaying;

  SoundPlayerModel({
    required this.currentTime,
    required this.totalTime,
    required this.progress,
    required this.isPlaying,
  });
}