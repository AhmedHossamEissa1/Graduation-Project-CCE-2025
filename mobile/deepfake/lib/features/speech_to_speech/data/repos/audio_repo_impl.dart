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
      String filePath, bool withMusic) async {
    FormData formData = FormData.fromMap({
      "audio": await MultipartFile.fromFile(
        filePath,
        filename: b.basename(filePath),
      ),
    });
    try {
      var result = await databaseService.uploadAudio(
          fromData: formData, path: filePath, withMusic: withMusic);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure(message: e.message.toString()));
    }
  }
}
