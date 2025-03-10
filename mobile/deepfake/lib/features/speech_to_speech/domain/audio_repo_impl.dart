import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';

class AudioRepoImpl implements AudioRepo{
  final DatabaseService databaseService;

  AudioRepoImpl({required this.databaseService});
  @override
  Future<Either<Failure, String>> uploadAudio(String filePath) {
    // TODO: implement uploadAudio
    throw UnimplementedError();
  }
}