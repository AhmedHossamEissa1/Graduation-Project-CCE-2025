import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

class CheckAuthService {
  Future<bool> checkAuth() async {
    final dio = Dio(BaseOptions(baseUrl: BackEndEndpoints.baseUrl));

    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = PersistCookieJar(storage: FileStorage(dir.path));

    dio.interceptors.add(CookieManager(cookieJar));

    try {
      final response = await dio.get(BackEndEndpoints.checkAuth);
      return response.statusCode == 200;
    } on DioException catch (e) {
      log("error in auth repo$e");
      return false;
    }
  }
}
