import 'dart:convert';
import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/models/user_model/user_model.dart';
import 'package:dio/dio.dart';

class CheckAuthService {
  Future<UserEntity> checkAuth() async {
    final dio = getIt<Dio>();
    final cookieJar = getIt<PersistCookieJar>();

    try {
      // Debug: Check what cookies we have
      final cookies =
          await cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
      log("=== CheckAuth Cookie Debug ===");
      log("Available cookies: ${cookies.length}");
      for (var cookie in cookies) {
        log("Cookie: ${cookie.name}=${cookie.value}");
      }
      log("==============================");

      // Make the request with proper cookie handling
      log("Making checkAuth request to: ${BackEndEndpoints.checkAuth}");

      // Ensure cookies are sent with the request
      final response = await dio.get(
        BackEndEndpoints.checkAuth,
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      log("CheckAuth response status: ${response.statusCode}");
      log("CheckAuth response data: ${response.data}");

      if (response.statusCode == 200) {
        String jsonString = jsonEncode(response.data);
        UserModel userModel = UserModel.fromJson(jsonString);
        UserEntity userEntity = userModel.toEntity(userModel);

        log("User authorized successfully: ${userEntity.firstName} ${userEntity.lastName}");
        return userEntity;
      } else {
        log("Unauthorized: ${response.statusCode}");
        return _createUnauthorizedUser();
      }
    } on DioException catch (e) {
      log("=== DioException Debug ===");
      log("Status code: ${e.response?.statusCode}");
      log("Response data: ${e.response?.data}");
      log("Request headers: ${e.requestOptions.headers}");
      log("Error type: ${e.type}");
      log("========================");

      return _createUnauthorizedUser();
    } catch (e) {
      log("General error in checkAuth: $e");
      return _createUnauthorizedUser();
    }
  }

  UserEntity _createUnauthorizedUser() {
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
