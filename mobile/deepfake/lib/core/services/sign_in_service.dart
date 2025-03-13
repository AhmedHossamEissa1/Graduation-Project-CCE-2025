import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/auth_cubit/auth_cubit.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:go_router/go_router.dart';

class SignInService {
  void signIn({
    required context,
    required email,
    required password,
  }) async {
    final dio = Dio(BaseOptions(
      baseUrl: 'http://10.0.2.2:4000',
      // Additional options if needed
    ));
    final cookieJar = CookieJar();
    dio.interceptors.add(CookieManager(cookieJar));
    try {
      final response = await dio.post(
        'http://10.0.2.2:4000/signin',
        data: {
          "email": email,
          "password": password,
        },
      );
      final authResponse = await dio.get('/checkAuth');
      if (response.statusCode == 200) {
        BoolManager().makeTrue();
        GoRouter.of(context).push(AppRouter.kHomeView);
      } else {
        customScaffold(context, message: response.data.toString());
      }
    } on DioException catch (e) {
      customScaffold(context, message: "Fail Sign In");
    }
  }
}
