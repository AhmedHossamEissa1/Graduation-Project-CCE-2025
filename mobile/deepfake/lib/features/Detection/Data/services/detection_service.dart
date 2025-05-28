// detection_service.dart

import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DetectionService {
  final String ip;
  late Dio dio;

  DetectionService(this.ip) {
    dio = Dio(BaseOptions(baseUrl: "http://$ip:4000"));
  }

  Future<String?> uploadAudioFile(String filePath) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));
      dio.interceptors.add(CookieManager(cookieJar));

      final cookies =
          await cookieJar.loadForRequest(Uri.parse('http://$ip:4000'));
      final cookieHeader =
          cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");

      final formData = FormData.fromMap({
        'uploadTime': returnDateNow(),
        'audio': await MultipartFile.fromFile(
          filePath,
          filename: p.basename(filePath),
        ),
      });

      final response = await dio.post(
        "/predict",
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Cookie": cookieHeader,
          },
        ),
      );

      return response.data['prediction'];
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.error is SocketException) {
        return "No internet connection"; // 👈 Return the error as a result
      } else {
        return "Unexpected error occurred";
      }
    } catch (e) {
      return "Something went wrong";
    }
  }
}
