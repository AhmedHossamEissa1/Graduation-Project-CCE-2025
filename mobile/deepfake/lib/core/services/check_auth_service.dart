import 'dart:convert';
import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/models/user_model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

class CheckAuthService {
  Future<UserEntity> checkAuth() async {
    final dio = Dio(BaseOptions(baseUrl: BackEndEndpoints.baseUrl));

    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));

    dio.interceptors.add(CookieManager(cookieJar));
    // CookieJar cookieJar = CookieJar();
    // dio.interceptors.add(CookieManager(cookieJar));
    // final cookies =
    //     await cookieJar.loadForRequest(Uri.parse('http://10.0.2.2:4000'));
    // String cookieHeader =
    //     cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");
    

    try {
      final response = await dio.get(BackEndEndpoints.checkAuth);
      // log("response status code ${response.statusCode}");
      // log("response data ${response.data}");
      String jsonString = jsonEncode(response.data);

      UserModel userModel = UserModel.fromJson(jsonString);
      // log("user model ${userModel.user?.email}");
      UserEntity userEntity = userModel.toEntity(userModel);
      // log("user entity ${userEntity.firstName}");
      //  log("Cookies before request: ${await cookieJar.loadForRequest(Uri.parse('http://10.0.2.2:4000'))}");

      return userEntity;
    } on DioException catch (e) {
      log("error in auth repo$e");
      return UserEntity(
        id: -1,
        authorizedMessage: "Not authorized",
        country: "",
        email: "",
        firstName: "",
        lastName: "",
        password: "",
      );
    }
  }
}
