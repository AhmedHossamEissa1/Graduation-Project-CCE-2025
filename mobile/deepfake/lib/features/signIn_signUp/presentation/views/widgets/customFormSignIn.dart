import 'dart:developer';

import 'package:deepfake/core/services/sign_in_service.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/user_methods.dart';
import 'package:deepfake/core/services/user_model.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Customformsignin extends StatefulWidget {
  const Customformsignin({super.key});

  @override
  State<Customformsignin> createState() => _CustomformsigninState();
}

class _CustomformsigninState extends State<Customformsignin> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final ValueNotifier<bool> checkController = ValueNotifier(false);

  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<void> signIn(BuildContext context) async {
    if (globalKey.currentState!.validate()) {
      final String email = emailController.text.trim();
      final String password = passwordController.text.trim();

      SignInService service = SignInService();
      service.signIn(context: context, email: email, password: password);
      // UserModel? user = await getUser();
      // log(user.toString());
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
                    Text(S.of(context).rememberme,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(S.of(context).donthaveaccount,
                    style: const TextStyle(color: Color(0xff0F1D45))),
                const Signupgesturedetecture(view: AppRouter.kSignUpView),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
