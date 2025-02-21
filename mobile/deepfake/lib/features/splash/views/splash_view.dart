import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/features/splash/views/widgets/splash_view_body.dart';
import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: SplashViewBody(),
    );
  }


    void executeNavigation() {
    bool isOnBoardingViewSeen =
        SharedPreferencesSingleton.getBool(kisOnBoardingView);
    Future.delayed(const Duration(seconds: 3), () {
      if (isOnBoardingViewSeen) {
        // Navigator.pushReplacementNamed(context, SigninView.routeName);
      } else {
        // Navigator.pushReplacementNamed(context, OnboardingView.routeName);
      }
    });
  }

}
