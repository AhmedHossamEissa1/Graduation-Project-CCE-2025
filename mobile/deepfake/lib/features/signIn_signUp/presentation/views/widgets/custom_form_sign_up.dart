
import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/sign_up_service.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/countryForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/customTextFieldNames.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signInGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/sign_with_google_button.dart';
import 'package:deepfake/generated/l10n.dart';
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
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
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
          customScaffold(context, message: "Fail Sign Up");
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
                  txt: S.of(context).firstname,
                ),
                const SizedBox(
                  height: 20,
                ),
                Customtextfieldnames(
                  controller: secondNameController,
                  txt: S.of(context).secondname,
                ),
                const SizedBox(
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
                  height: screenHeight * 0.015,
                ),
                Countryform(
                  controller: cityController,
                ),
                SizedBox(
                  height: screenHeight * 0.025,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckIcon(
                      controller: checkController,
                    ),
                    SizedBox(
                      width: screenWidth * 0.07,
                    ),
                    SizedBox(
                      width: screenWidth * .66,
                      child: Text(
                        '"${S.of(context).termssignup}"',
                        style: const TextStyle(color: Color(0xff0F1D45)),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: screenHeight * 0.03,
                ),
                GestureDetector(
                  onTap: () async {
                    if (!checkController.value) {
                      // Show error message if checkbox is not checked
                      customScaffold(context,
                          message: "Please accept the terms to continue");
                      return; // Stop execution
                    }

                    if (globalKey.currentState!.validate()) {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      final firstName = firstNameController.text.trim();
                      final lastName = secondNameController.text.trim();
                      final country = cityController.text.trim();

                      final SignUpService service = SignUpService();
                      service.signUp(
                          context: context,
                          firstName: firstName,
                          lastName: lastName,
                          email: email,
                          password: password,
                          country: country);
                    }
                  },
                  child: const Continuebutton(),
                ),
                SizedBox(
                  height: screenHeight * 0.02,
                ),
                GestureDetector(
                  onTap: () {
                    log("Sign in with Google");
                    BlocProvider.of<SignUpCubit>(context).signInWithGoogle();
                  },
                  child: SignWithGoogleButton(
                    str: S.of(context).signwithgoogle,
                  ),
                ),
                SizedBox(
                  height: screenHeight * 0.01,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).alreadyHaveAccount,
                      style: const TextStyle(color: Color(0xff0F1D45)),
                    ),
                    const SignIngesturedetecture(
                      view: AppRouter.kSignInView,
                    ),
                  ],
                ),
                SizedBox(
                  height: screenHeight * 0.05,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
