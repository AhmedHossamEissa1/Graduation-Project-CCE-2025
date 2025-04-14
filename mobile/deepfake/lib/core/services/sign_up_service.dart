import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class SignUpService {
  void signUp(
      {required context,
      required firstName,
      required lastName,
      required email,
      required password,
      required country}) async {
    final Dio dio = getIt.get<Dio>();
    try {
      final response = await dio.post(
        'http://$ip:4000/signup',
        data: {
          "first-name": firstName,
          "last-name": lastName,
          "email": email,
          "password": password,
          "country": country,
          "check": "accepted",
        },
      );

      if (response.statusCode == 200) {
        GoRouter.of(context).push(AppRouter.kHomeView);
      } else {
        customScaffold(context, message: response.data.toString());
      }
    } on DioException catch (e) {
      customScaffold(context, message: "Fail Sign Up");
    }
  }
}
