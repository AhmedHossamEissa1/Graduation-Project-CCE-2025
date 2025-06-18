class AudioModel {
  final String filePath;
  final String timestamp;
  final String prediction;

  AudioModel({
    required this.filePath,
    required this.timestamp,
    required this.prediction,
  });

  factory AudioModel.fromJson(Map<String, dynamic> json) {
    return AudioModel(
      filePath: json['file_name'],
      timestamp: json['date'],
      prediction: json['detection_value'],
    );
  }
}
