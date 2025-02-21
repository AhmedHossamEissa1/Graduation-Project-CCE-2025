import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/countryForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/customTextFieldNames.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/sign_up_with_google_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomformsignUp extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController secondNameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final ValueNotifier<bool> checkController = ValueNotifier(false);

  bool isLoading = false;
  String? email;
  String? passwrod;
  String? country;
  CustomformsignUp({super.key});

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.of(context).size.height;
    GlobalKey<FormState> globalKey = GlobalKey();
    return BlocConsumer<SignUpCubit, SignUpStates>(
      listener: (BuildContext context, SignUpStates state) {
        if (state is LoadingSignUp) {
          isLoading = true;
        }
        if (state is SuccessSignUp) {
          isLoading = false;
          GoRouter.of(context).push(AppRouter.kHomeView);
        } else if (state is FailSignUp) {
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
                Customtextfieldnames(
                  controller: firstNameController,
                  txt: 'First Name',
                ),
                SizedBox(
                  height: 20,
                ),
                Customtextfieldnames(
                  controller: secondNameController,
                  txt: 'Second Name',
                ),
                SizedBox(
                  height: 20,
                ),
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
                SizedBox(
                  height: screenheight * 0.015,
                ),
                Countryform(
                  controller: cityController,
                ),
                SizedBox(
                  height: screenheight * 0.025,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckIcon(
                      controller: checkController,
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    SizedBox(
                      width: 260,
                      child: Text(
                          '"I am 13 years of age or older and agree to the terms of the Steam Subscriber Agreement and the Valve Privacy Policy."'),
                    )
                  ],
                ),
                SizedBox(
                  height: screenheight * 0.02,
                ),
                GestureDetector(
                  onTap: () async {
                    if (!checkController.value) {
                      // Show error message if checkbox is not checked
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.red,
                          content: Text("Please accept the terms to continue."),
                        ),
                      );
                      return; // Stop execution
                    }

                    if (globalKey.currentState!.validate()) {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      final firstName = firstNameController.text.trim();
                      final lastName = secondNameController.text.trim();
                      final country = cityController.text.trim();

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
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.red,
                            content: Text(e.response?.data ?? "Sign Up Failed"),
                          ),
                        );
                      }
                    }
                  },
                  child: const Continuebutton(),
                ),
                SizedBox(
                  height: 10,
                ),
                GestureDetector(
                  child: SignUpWithGoogleButton(),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have and Account? ",
                      style: TextStyle(color: Color(0xff0F1D45)),
                    ),
                    Signupgesturedetecture(view: AppRouter.kSignInView,),
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
