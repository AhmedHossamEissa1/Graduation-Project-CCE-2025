import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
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
        SizedBox(
          height: 20,
        ),
        CustomHomecard(
          onTap: () {
            log("click");
            GoRouter.of(context).push(AppRouter.kDetectionView);
          },
          img: Assets.assetsImagesLamb,
          title: 'Detection Audio',
          description:
              'Analyze whether the audio is real or AI-generated in seconds. Perfect for ensuring authenticity in media or just for fun.',
        ),
        CustomHomecard(
          onTap: () {
            log("click");
            GoRouter.of(context).push(AppRouter.kSpeechView);
          },
          img: Assets.assetsImagesSpeak,
          title: 'Speech To Speech',
          description:
              'AI Technology allows for highly realistic voice conversions, opening up new possibilities in entertainment, content creation, and beyond',
        ),
        CustomHomecard(
          onTap: () {
            GoRouter.of(context).push(AppRouter.kGameView);

            GoRouter.of(context).push(AppRouter.kGameView);
          },
          img: Assets.assetsImagesGame,
          title: 'Interactive Games',
          description:
              'Challenge yourself with our fun game mode to guess if the audio is human or AI-made, and improve your skills while having fun.',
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
              const Text(
                "watch how detect works",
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
