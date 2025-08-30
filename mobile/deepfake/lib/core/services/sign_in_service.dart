import 'dart:developer';
import 'dart:io';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class SignInService {
  Future<bool> signIn({
    required context,
    required email,
    required password,
  }) async {
    final dio = getIt<Dio>(); // Use the same Dio instance

    try {
      final response = await dio.post('/signin',
          data: {'email': email, 'password': password},
          options: Options(headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          }));

      if (response.statusCode == 200) {
        print(response.data);
        GoRouter.of(context).push(AppRouter.kHomeView);
        return true;
      } else {
        customScaffold(context, message: response.data.toString());
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.error is SocketException) {
        customScaffold(context, message: S.of(context).noInternet);
        // customScaffold(context, message: S.of(context).noInternet);
        return false;
      } else {
        // customScaffold(context, message: "Failed to sign in");
        customScaffold(context, message: S.of(context).checkEmailPassword);
        return false;
      }
    } catch (e) {
      customScaffold(context, message: S.of(context).wrong);
      return false;
    }
    return true;
  }

  Future<bool> signInWithGoogle({
    required context,
    required String email,
    required String displayName,
    String? country,
    required String uid,
  }) async {
    final dio = getIt<Dio>(); // Use the same Dio instance from service locator

    try {
      final response = await dio.post(
        '/google-signin',
        data: {
          'email': email,
          'displayName': displayName,
          'photoURL': country,
          'uid': uid,
          'provider': 'google',
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      log("Google sign-in response: ${response.data}");

      if (response.statusCode == 200) {
        print("Google sign-in successful: ${response.data}");
        return true;
      } else {
        customScaffold(context, message: response.data.toString());
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        customScaffold(context, message: S.of(context).noInternet);
        return false;
      } else {
        customScaffold(context, message: "Google sign-in failed: ${e.message}");
        return false;
      }
    } catch (e) {
      customScaffold(context, message: "Error: ${e.toString()}");
      return false;
    }
  }
}
