import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Customformsignin extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final ValueNotifier<bool> checkController = ValueNotifier(false);
  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  bool isLoading = false;

  Customformsignin({super.key});

  Future<void> signIn(BuildContext context) async {
    if (globalKey.currentState!.validate()) {
      final String email = emailController.text.trim();
      final String password = passwordController.text.trim();

      final Dio dio = Dio();
      try {
        final response = await dio.post(
          'http://10.0.2.2:4000/signin', // Update with actual backend URL
          data: {
            "email": email,
            "password": password,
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(e.response?.data ?? "Sign In Failed"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return ModalProgressHUD(
      blur: 1,
      color: Colors.transparent,
      inAsyncCall: isLoading,
      child: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Emailform(controller: emailController, email: ""),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Passwordform(controller: passwordController, password: ""),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CheckIcon(controller: checkController),
                    SizedBox(width: screenWidth * 0.02),
                    const Text("Remember Me",
                        style: TextStyle(color: Color(0xff0F1D45))),
                  ],
                ),
                const Forgetpasswordgesturedetector(),
              ],
            ),
            SizedBox(height: screenHeight * 0.05),
            GestureDetector(
              onTap: () => signIn(context),
              child: const Continuebutton(),
            ),
            SizedBox(height: screenHeight * 0.04),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an Account? ",
                    style: TextStyle(color: Color(0xff0F1D45))),
                Signupgesturedetecture(view: AppRouter.kSignUpView),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
