import 'package:hive/hive.dart';

part 'audio_model.g.dart'; // generated file for Hive

@HiveType(typeId: 0)
class AudioModel {
  @HiveField(0)
  final String filePath;

  @HiveField(1)
  final String timestamp;

  @HiveField(2)
  final String prediction;

  AudioModel({
    required this.filePath,
    required this.timestamp,
    required this.prediction,
  });
}
