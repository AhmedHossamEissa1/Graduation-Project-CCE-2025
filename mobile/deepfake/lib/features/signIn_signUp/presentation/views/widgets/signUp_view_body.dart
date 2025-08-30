import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/custom_form_sign_up.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: screenheight * 0.03,
          ),
          Text(
            S.of(context).createaccount,
            style: Styles.textStyle22,
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          Container(
            width: screenWidth * 0.9,
            decoration: BoxDecoration(
              color: const Color(0xffF8F8F8),
              borderRadius: BorderRadius.circular(
                8,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(right: 15, left: 15, top: 40),
              child: CustomformsignUp(),
            ),
          ),
        ],
      )),
    );
  }
}
