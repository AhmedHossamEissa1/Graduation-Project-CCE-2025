import 'dart:convert';
import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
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
    final cookieJar = PersistCookieJar(storage: FileStorage(dir.path));

    dio.interceptors.add(CookieManager(cookieJar));

    try {
      final response = await dio.get(BackEndEndpoints.checkAuth);
      log("response status code ${response.statusCode}");
      log("response data ${response.data}");
      String jsonString = jsonEncode(response.data);

      UserModel userModel = UserModel.fromJson(jsonString);
      log("user model ${userModel.user?.email}");
      UserEntity userEntity = userModel.toEntity(userModel);
      log("user entity ${userEntity.firstName}");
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
