import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
import 'package:deepfake/features/home/presentation/views/widgets/play_video_widget.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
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
        CustomHomeCard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kDetectionView);
          },
          img: Assets.assetsImagesLamb,
          title: S.of(context).DetectionHomeCardTitle,
          description: S.of(context).DetectionHomeCardDescription,
        ),
        CustomHomeCard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kSpeechView);
          },
          img: Assets.assetsImagesSpeak,
          title: S.of(context).SpeechToSpeechHomeCardTitle,
          description: S.of(context).SpeechToSpeechHomeCardDescription,
        ),
        CustomHomeCard(
          onTap: () {
            GoRouter.of(context).push(AppRouter.kSpeechToTextView);
          },
          img: Assets.assetsImagesSpeak,
          title: S.of(context).speech_to_text,
          description: S.of(context).speech_to_text_description,
        ),
        CustomHomecard(
          onTap: () {
            // log("click");
            GoRouter.of(context).push(AppRouter.kTextToSpeech);
          },
          img: Assets.assetsTextToSpeech,
          title: S.of(context).CardSpeechTitle,
          description: S.of(context).CardSpeechDescription,
        ),
        CustomHomeCard(
          onTap: () {
            GoRouter.of(context).push(AppRouter.kGameView);
          },
          img: Assets.assetsImagesGame,
          title: S.of(context).GameHomeCardTitle,
          description: S.of(context).GameHomeCardDescription,
        ),
        const PlayVideoWidget()
      ],
    );
  }
}
