import 'dart:async';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Customformsignin extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final ValueNotifier<bool> checkController = ValueNotifier(false);
  bool isLoading = false;
  String? email;
  String? passwrod;
  Customformsignin({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    GlobalKey<FormState> globalKey = GlobalKey();
    return BlocConsumer<SigninCubit, SigninStates>(
      listener: (BuildContext context, SigninStates state) {
        if (state is LoadingSignIn) {
          isLoading = true;
        }
        if (state is SuccessSignIn) {
          isLoading = false;
          GoRouter.of(context).push(AppRouter.kHomeView);
        } else if (state is FailSignIn) {
          isLoading = false;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text("Wrong email or password"),
            ),
          );
        }
      },
      builder: (context, state) {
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
                  child: Emailform(
                    controller: emailController,
                    email: emailController.text,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Passwordform(
                    controller: passwordController,
                    password: passwordController.text,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CheckIcon(
                          controller: checkController,
                        ),
                        SizedBox(
                          width: screenWidth * 0.02,
                        ),
                        const Text(
                          "Remember Me",
                          style: TextStyle(color: Color(0xff0F1D45)),
                        ),
                      ],
                    ),
                    const Forgetpasswordgesturedetector(),
                  ],
                ),
                SizedBox(
                  height: screenheight * 0.05,
                ),
                GestureDetector(
                  onTap: () {
                    if (globalKey.currentState!.validate()) {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      BlocProvider.of<SigninCubit>(context)
                          .signInFun(email: email, password: password);
                    }
                  },
                  child: const Continuebutton(),
                ),
                SizedBox(
                  height: screenheight * 0.04,
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have and Account? ",
                      style: TextStyle(color: Color(0xff0F1D45)),
                    ),
                    Signupgesturedetecture(
                      view: AppRouter.kSignUpView,
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
