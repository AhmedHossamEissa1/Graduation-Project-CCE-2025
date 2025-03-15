import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/auth_cubit/auth_cubit.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/user_methods.dart';
import 'package:deepfake/core/services/user_model.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:hive/hive.dart';

class SignInService {
  void signIn({
    required context,
    required email,
    required password,
  }) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2:4000'));
    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = PersistCookieJar(storage: FileStorage(dir.path)); //! do not delete this code
    dio.interceptors.add(CookieManager(cookieJar)); //! this is the cookie manager

    try {
      final response = await dio.post(
        '/signin',
        data: {'email': email, 'password': password},
      );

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
      customScaffold(context, message: "Fail Sign In");
    }
  }
}
