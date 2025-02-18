import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.vertical,
      children: [
        const CustomAppbar(),
        const SizedBox(
          height: 20,
        ),
        CustomHomecard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kDetectionView);
          },
          img: Assets.assetsImagesLamb,
          title: S.of(context).DetectionHomeCardTitle,
          description: S.of(context).DetectionHomeCardDescription,
        ),
        CustomHomecard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kSpeechView);
          },
          img: Assets.assetsImagesSpeak,
          title: S.of(context).SpeechToSpeechHomeCardTitle,
          description: S.of(context).SpeechToSpeechHomeCardDescription,
        ),
        CustomHomecard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kTextToSpeech);
          },
          img: Assets.assetsTextToSpeech,
          title: S.of(context).TextToSpeechHomeCardTitle,
          description: S.of(context).TextToSpeechHomeCardDescription,
        ),
        CustomHomecard(
          onTap: () {
            GoRouter.of(context).push(AppRouter.kGameView);
          },
          img: Assets.assetsImagesGame,
          title: S.of(context).GameHomeCardTitle,
          description: S.of(context).GameHomeCardDescription,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 30, top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Assets.assetsImagesHomePlayVideo,
                width: 28,
              ),
              const SizedBox(
                width: 20,
              ),
              Text(
                S.of(context).watchVideo,
                style: TextStyle(
                    color: Color(0xffE974D0),
                    fontSize: 20,
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xffE974D0)),
              )
            ],
          ),
        )
      ],
    );
  }
}
