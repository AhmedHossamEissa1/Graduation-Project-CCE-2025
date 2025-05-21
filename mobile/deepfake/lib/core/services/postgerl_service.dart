import 'dart:developer';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dartz/dartz.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PostgerlService implements DatabaseService {
  @override
  Future<Either<ServerFailure, String>> uploadAudio({
    required String path,
    required FormData formData,
    required bool withMusic,
    required String characterId,
  }) async {
    final dio = getIt.get<Dio>()
      ..options = BaseOptions(
        baseUrl: BackEndEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(minutes: 3),
        responseType: ResponseType.bytes,
      );

    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));
    dio.interceptors.add(CookieManager(cookieJar));

    try {
      Response<List<int>>? response;
      log('character id: $characterId');
      if (!withMusic) {
        final file = await MultipartFile.fromFile(
          path,
          filename: p.basename(path),
        );
        final formData = FormData.fromMap({
          'source': file,
          'character_id': characterId,
          'mode': kspeechtospeechMode,
        });

        response = await dio.post<List<int>>(
          BackEndEndpoints.speechToSpeech,
          data: formData,
          options: Options(
            headers: {
              'Accept': 'application/octet-stream',
            },
            responseType: ResponseType.bytes,
          ),
        );
      } else {
        final file = await MultipartFile.fromFile(
          path,
          filename: p.basename(path),
        );
        final formData = FormData.fromMap({
          'source': file,
          'character_id': characterId,
          'mode': kspeechtoMusic,
        });

        response = await dio.post<List<int>>(
          BackEndEndpoints.speechToSpeech,
          data: formData,
          options: Options(
            headers: {
              'Accept': 'application/octet-stream',
            },
            responseType: ResponseType.bytes,
          ),
        );
      }

      String? fileName = _getFileNameFromResponse(response) ??
          'converted_audio_${DateTime.now().millisecondsSinceEpoch}.wav';

      log('Returned filename: $fileName');

      final outputPath = p.join(dir.path, fileName);
      await File(outputPath).writeAsBytes(response.data!);
      return Right(outputPath);
    } on DioException catch (e) {
      log('Dio error: ${e.message}');
      return Left(ServerFailure(message: e.message ?? 'Unknown error'));
    }
  }
}

String? _getFileNameFromResponse(Response response) {
  try {
    final contentDisp = response.headers['content-disposition']?.first;
    if (contentDisp != null) {
      final filename = contentDisp
          .split(';')
          .firstWhere((e) => e.trim().startsWith('filename='))
          .split('=')[1]
          .replaceAll('"', '')
          .trim();
      return filename.replaceAll(RegExp(r'[^a-zA-Z0-9\-_.]'), '_');
    }
  } catch (e) {
    log('Filename parse error: $e');
  }
  return null;
}
