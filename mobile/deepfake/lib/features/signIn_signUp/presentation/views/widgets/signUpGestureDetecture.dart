import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Signupgesturedetecture extends StatelessWidget {
  final String view;
  const Signupgesturedetecture({super.key, required this.view});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(view);
      },
      child: GradientText(
        text: S.of(context).signup,
        gradient: kGradientButton,
        style: Styles.textStyle14,
      ),
    );
  }
}
