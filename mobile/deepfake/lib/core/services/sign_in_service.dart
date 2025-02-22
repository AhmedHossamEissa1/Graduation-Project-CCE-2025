import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class SignInService {
  void signIn({
    required context,
    required email,
    required password,
  }) async {
    final Dio dio = Dio();
    try {
      final response = await dio.post(
        'http://10.0.2.2:4000/signin',
        data: {
          "email": email,
          "password": password,
        },
      );

      if (response.statusCode == 200) {
        GoRouter.of(context).push(AppRouter.kHomeView);
      } else {
        customScaffold(context, message: response.data.toString());
      }
    } on DioException catch (e) {
      customScaffold(context, message: "Fail Sign In");
    }
  }
}
