import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';

class Signupgesturedetecture extends StatelessWidget {
  const Signupgesturedetecture({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
      },
      child: GradientText(
                  text: "Sign Up",
                  gradient: kGradientButton,
                  style: Styles.textStyle14,
                ),
    );
  }
}