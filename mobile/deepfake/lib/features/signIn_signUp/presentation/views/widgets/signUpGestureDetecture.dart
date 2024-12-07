import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Signupgesturedetecture extends StatelessWidget {
  const Signupgesturedetecture({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
         GoRouter.of(context).push(AppRouter.kSignUpView);
      },
      child: GradientText(
                  text: "Sign Up",
                  gradient: kGradientButton,
                  style: Styles.textStyle14,
                ),
    );
  }
}