import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/features/home/presentation/views/widgets/customCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.vertical,
      children: [
        Customcard(
          img: Assets.assetsImagesLamb,
          title: 'Detection Audio',
          description:
              'Analyze whether the audio is real or AI-generated in seconds. Perfect for ensuring authenticity in media or just for fun.',
        ),
        Customcard(
          img: Assets.assetsImagesSpeak,
          title: 'Speech To Speech',
          description:
              'AI Technology allows for highly realistic voice conversions, opening up new possibilities in entertainment, content creation, and beyond',
        ),
        Customcard(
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
              SizedBox(
                width: 20,
              ),
              Text(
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
