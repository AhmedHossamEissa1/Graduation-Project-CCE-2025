import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/custom_textFormField.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  static String id = 'SigninPage';
  String? email;

  String? password;

  bool isloading = false;

  GlobalKey<FormState> globalKey = GlobalKey();
  SignInViewBody({super.key});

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
          "Sign IN",
          style: Styles.textStyle22,
        ),
        SizedBox(
          height: screenheight * 0.02,
        ),
        Container(
          width: screenWidth * 0.9,
          height: screenheight * 0.53,
          decoration: BoxDecoration(
            color: Color(0xffF8F8F8),
            borderRadius: BorderRadius.circular(
              10,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(right: 15, left: 15, top: 40),
            child: Form(
              key: globalKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: CustomTextFormfield(
                      onChanged: (value) {
                        email = value;
                      },
                      input: "Email Address",
                      prefixIcon: Icons.email,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: CustomTextFormfield(
                      obSecureText: true,
                      onChanged: (value) {
                        password = value;
                      },
                      input: "Password",
                      prefixIcon: Icons.lock,
                      suffixIcon: Icons.remove_red_eye,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                            ),
                            width: screenWidth * 0.075,
                            height: screenheight * 0.04,
                            decoration: BoxDecoration(
                                gradient: kGradientButton,
                                borderRadius: BorderRadius.circular(3)),
                          ),
                          SizedBox(
                            width: screenWidth * 0.02,
                          ),
                          Text(
                            "Remember Me",
                            style: TextStyle(color: Color(0xff0F1D45)),
                          ),
                        ],
                      ),
                      GradientText(
                          style: Styles.textStyle19,
                          text: 'Forgot Password?',
                          gradient: kGradientButton),
                    ],
                  ),
                  SizedBox(
                    height: screenheight * 0.05,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (globalKey.currentState!.validate()) {
                        //
                      }
                    },
                    child: Container(
                      child: Center(
                        child: Text("Continue", style: Styles.textStyle14),
                      ),
                      width: screenWidth * 0.85,
                      height: screenheight * 0.065,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        gradient: kGradientButton,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.04,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have and Account? ",
                        style: TextStyle(color: Color(0xff0F1D45)),
                      ),
                      GradientText(
                        text: "Sign Up",
                        gradient: kGradientButton,
                        style: Styles.textStyle14,
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        )
      ],
    )));
  }
}
