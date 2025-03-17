class AudioModel {
  final String filePath;
  final String timestamp;
  final String prediction;

  AudioModel(
      {required this.filePath,
      required this.timestamp,
      required this.prediction});
}
