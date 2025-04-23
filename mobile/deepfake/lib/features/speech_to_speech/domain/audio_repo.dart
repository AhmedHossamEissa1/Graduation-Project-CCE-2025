import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';

abstract class AudioRepo {
  Future<Either<Failure, String>> uploadAudio(String filePath, bool withMusic, String character_id);
}
