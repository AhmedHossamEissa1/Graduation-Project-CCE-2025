import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/customFormSignIn.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/customFormSignUp.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/custom_textFormField.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpViewBody extends StatelessWidget {
  SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return GradientBackground(
        child: Center(
            child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Create Your Account",
          style: Styles.textStyle22,
        ),
        SizedBox(
          height: screenheight * 0.02,
        ),
        Container(
          width: screenWidth * 0.9,
          height: screenheight * 0.66,
          decoration: BoxDecoration(
            color: Color(0xffF8F8F8),
            borderRadius: BorderRadius.circular(
              8,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(right: 15, left: 15, top: 40),
            child: CustomformsignUp(),
          ),
        )
      ],
    )));
  }
}
