import 'dart:developer';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class PostgerlService implements DatabaseService {
  @override
  Future<String> uploadAudio({
    required String path,
    required FormData formData,
    required bool withMusic,
    required String character_id,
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
      formData.fields.add(MapEntry('character_id', character_id));

      final Response response;
      // if (!withMusic) {
        response = await dio.post<List<int>>(
          BackEndEndpoints.speechToSpeech,
          data: formData,
          options: Options(
            headers: {
              'Accept': 'application/octet-stream',
            },
           responseType: ResponseType.bytes
          ),
        );

      // }

      final outputPath = p.join(dir.path, 'output_audio.wav');
      await File(outputPath).writeAsBytes(response.data!);


      return outputPath;
    } on DioException catch (e) {
      log('Error: ${e.message}');
      rethrow;
    }
  }
}


      //       // Save the audio file to a local directory
      //       final audioFilePath = '$path/output_audio.mp3';
      //       final file = File(audioFilePath);
      //       await file.writeAsBytes(response.data);

      //       return audioFilePath;
      //   ),
      // );