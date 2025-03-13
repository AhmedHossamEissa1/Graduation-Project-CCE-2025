import 'dart:developer';

import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/services/check_auth_service.dart';
import 'package:dio/dio.dart';

class AuthRepoImple implements AuthRepo {
  final CheckAuthService checkAuthService;
  AuthRepoImple({required this.checkAuthService});
  @override
  Future<bool> isAuthorized() async {
    try {
      final bool isAuthorized = await checkAuthService.checkAuth();

      return isAuthorized;
    } on DioException catch (e) {
      log("error in auth repo$e");
    }
    return false;
  }
}
