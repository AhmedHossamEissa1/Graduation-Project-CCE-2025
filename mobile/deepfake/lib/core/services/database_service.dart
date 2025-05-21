import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:dio/dio.dart';

abstract class DatabaseService {
 Future<Either<Failure, String>> uploadAudio(
      {required String path,
      required FormData formData,
      required bool withMusic,
      required String characterId});
}
