import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';


class SignUpWithGoogleButton extends StatelessWidget {
  const SignUpWithGoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Container(
      width: screenWidth * 0.85,
      height: screenheight * 0.065,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: kGradientButton,
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(S.of(context).signwithgoogle, style: Styles.textStyle14),
            Image.asset(
              'assets/images/google.png',
              width: 20,
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
