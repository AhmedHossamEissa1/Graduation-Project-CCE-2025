import 'dart:developer';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';

class SignInService {
  Future<bool> signIn({
    required context,
    required email,
    required password,
  }) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://$ip:4000'));
    final dir = await getApplicationDocumentsDirectory();

    final cookieJar = getIt<PersistCookieJar>(
        param1: FileStorage(dir.path)); //! do not delete this code
    dio.interceptors
        .add(CookieManager(cookieJar)); //! this is the cookie manager

    final cookies =
        await cookieJar.loadForRequest(Uri.parse('http://$ip:4000'));
    String cookieHeader =
        cookies.map((cookie) => "${cookie.name}=${cookie.value}").join("; ");

    try {
      final response = await dio.post('/signin',
          data: {'email': email, 'password': password},
          options: Options(headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Cookie': cookieHeader, // Manually add cookies
          }));
      log("Cookies before request: ${await cookieJar.loadForRequest(Uri.parse('http://$ip:4000'))}");

      if (response.statusCode == 200) {
        print(response.data);
        // Store the user data in Hive
        // UserModel user = UserModel.fromMap(response.data);

        // var userBox = await Hive.openBox<UserModel>('userBox');
        // userBox.put('currentUser', user); // Store the user object

        // Navigate to the home view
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
}
