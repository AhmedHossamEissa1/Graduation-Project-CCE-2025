import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/customFormSignIn.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Center(
        child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).email,
            style: Styles.textStyle22,
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          Container(
            width: screenWidth * 0.9,
            height: screenheight * 0.6,
            decoration: BoxDecoration(
              color: const Color(0xffF8F8F8),
              borderRadius: BorderRadius.circular(
                8,
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.only(right: 15, left: 15, top: 40),
              child: Customformsignin(),
            ),
          )
        ],
      ),
    ));
  }
}
