import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:flutter/material.dart';

class Customform extends StatelessWidget {
  const Customform({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    GlobalKey<FormState> globalKey = GlobalKey();
    return Form(
      key: globalKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Emailform(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Passwordform(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CheckIcon(),
                  SizedBox(
                    width: screenWidth * 0.02,
                  ),
                  Text(
                    "Remember Me",
                    style: TextStyle(color: Color(0xff0F1D45)),
                  ),
                ],
              ),
              Forgetpasswordgesturedetector(),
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
            child: Continuebutton(),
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
              Signupgesturedetecture(),
            ],
          )
        ],
      ),
    );
  }
}
