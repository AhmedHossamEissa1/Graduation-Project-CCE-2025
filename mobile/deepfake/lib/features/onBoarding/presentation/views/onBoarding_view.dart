import 'package:deepfake/features/onBoarding/presentation/views/widgets/onBoarding_view_body.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/gradient_background.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          child: OnBoardingViewBody(),
        ),
      ),
    );
  }
}
