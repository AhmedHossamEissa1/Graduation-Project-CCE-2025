import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart';

class SignUpService {
  void signUp(
      {required context,
      required firstName,
      required lastName,
      required email,
      required password,
      required country}) async {
    final Dio dio = Dio();
    try {
      final response = await dio.post(
        'http://10.0.2.2:4000/signup',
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(response.data.toString()),
          ),
        );
      }
    } on DioException catch (e) {
      customScaffold(context, message: "Fail Sign Up");
    }
  }
}
