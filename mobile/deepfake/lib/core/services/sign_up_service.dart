import 'dart:io';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';

class SignUpService {
  void signUp({
    required context,
    required firstName,
    required lastName,
    required email,
    required password,
    required country,
  }) async {
    final dio = getIt.get<Dio>()
      ..options = BaseOptions(
        baseUrl: BackEndEndpoints.baseUrl, // Using BackEndEndpoints.baseUrl
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(minutes: 3),
        // responseType: ResponseType.bytes, // Consider if you need bytes or default (JSON)
      );
    final dir = await getApplicationDocumentsDirectory();

    final cookieJar = getIt<PersistCookieJar>(
        param1: FileStorage(dir.path)); //! do not delete this code
    dio.interceptors.add(CookieManager(cookieJar)); //! cookie manager
    
    final cookies = await cookieJar.loadForRequest(Uri.parse('http://$ip:4000'));
    String cookieHeader = cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");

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
          'Cookie': cookieHeader,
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