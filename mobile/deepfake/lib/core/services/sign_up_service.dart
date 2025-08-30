import 'dart:io';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class SignUpService {
  void signUp({
    required context,
    required firstName,
    required lastName,
    required email,
    required password,
    required country,
  }) async {
    final dio = getIt.get<Dio>();

    try {
      final response = await dio.post(
        '/signup',
        data: {
          "first-name": firstName,
          "last-name": lastName,
          "email": email,
          "password": password,
          "country": country,
          "check": "accepted",
        },
        options: Options(headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        GoRouter.of(context).push(AppRouter.kHomeView);
      } else {
        customScaffold(context, message: response.data.toString());
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.error is SocketException) {
        customScaffold(context, message: "No internet connection");
      } else {
        customScaffold(context, message: "Failed to sign up");
      }
    } catch (e) {
      customScaffold(context, message: "Something went wrong");
    }
  }
}
