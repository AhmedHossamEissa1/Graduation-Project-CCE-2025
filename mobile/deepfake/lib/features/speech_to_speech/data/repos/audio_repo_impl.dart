import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as b;

class AudioRepoImpl implements AudioRepo {
  final DatabaseService databaseService;

  AudioRepoImpl({required this.databaseService});
  @override
  Future<Either<Failure, String>> uploadAudio(
      String filePath, bool withMusic,String character_id) async {
    FormData formData = FormData.fromMap({
      "source": await MultipartFile.fromFile(
        filePath,
        filename: b.basename(filePath),
      ),
    });

  log("audio returned from the model in the repo");
  var result = await databaseService.uploadAudio(
      formData: formData, path: filePath, withMusic: withMusic,characterId: character_id);
  result.fold(
    (failure) {
      log("audio returned from the model in the repo");
      return Left(failure);
    },
    (audio) {
      log("audio returned from the model in the repo");
      return Right(audio);
    },
  );
  return result;

  }
}
