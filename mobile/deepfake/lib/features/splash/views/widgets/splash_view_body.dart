import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    executeNavigation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: SvgPicture.asset(Assets.assetsImagesLogo),
        ),
        kSizedBox16,
        Text("Deep Fake", style: Styles.textStyle22),
        Text(
          S.of(context).reveal,
          style: Styles.textStyle22.copyWith(
            color: const Color.fromARGB(255, 151, 38, 232),
          ),
        ),
      ],
    );
  }

  void executeNavigation() {
    bool isOnBoardingViewSeen =
        SharedPreferencesSingleton.getBool(kisOnBoardingView);
    Future.delayed(const Duration(seconds: 2), () {
      if (isOnBoardingViewSeen) {
        // Navigator.pushReplacementNamed(context, SigninView.routeName);
        GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
      } else {
        GoRouter.of(context).pushReplacement(AppRouter.kOnBoardingView);
      }
    });
  }
}
