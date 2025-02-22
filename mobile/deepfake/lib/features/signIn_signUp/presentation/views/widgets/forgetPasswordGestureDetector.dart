import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class Forgetpasswordgesturedetector extends StatelessWidget {
  const Forgetpasswordgesturedetector({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: GradientText(
          style: Styles.textStyle19,
          text: S.of(context).forgetPassword,
          gradient: kGradientButton),
    );
  }
}
