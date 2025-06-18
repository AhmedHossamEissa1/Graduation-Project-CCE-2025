import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

class GetAudioService {
  Future<List<AudioModel>> fetchAudios() async {
        final dio = getIt.get<Dio>()
      ..options = BaseOptions(
        baseUrl: BackEndEndpoints.baseUrl,
      );
    final dir = await getApplicationDocumentsDirectory();

    final cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));
    dio.interceptors.add(CookieManager(cookieJar));

    final cookies =
        await cookieJar.loadForRequest(Uri.parse('http://$ip:4000'));
    final cookieHeader =
        cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");

    try {
      final response = await dio.get(
        '/userDataWithAudio',
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Cookie': cookieHeader,
        }),
      );

      if (response.statusCode == 200) {
        log("Audio fetch response: ${response.data}");
        final List<dynamic> data = response.data;

        return data.map((json) => AudioModel.fromJson(json)).toList();
      } else {
        log("Audio fetch failed with status: ${response.statusCode}");
        return [];
      }
    } on DioException catch (e) {
      log("DioException while fetching audios: $e");
      return [];
    } catch (e) {
      log("Unexpected error while fetching audios: $e");
      return [];
    }
  }
}
