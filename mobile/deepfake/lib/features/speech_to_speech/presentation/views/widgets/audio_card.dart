import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AudioCard extends StatelessWidget {
  const AudioCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(16),
        ),
        gradient: kGradientCard,
      ),
      child: Column(
        children: [
          kSizedBox16,
          Text(
            "Audio title",
            style: Styles.textStyle12,
          ),
          kSizedBox16,
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AudioInnerCard(),
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(Assets.assetsImagesSpeechCancelIcon),
                )
              ],
            ),
          ),
          kSizedBox16,
        ],
      ),
    );
  }
}

class AudioInnerCard extends StatelessWidget {
  const AudioInnerCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Colors.white),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(Assets.assetsImagesSpeechPlayAudio),
          ),
          Text(
            "Play Original Audio",
            style: Styles.textStyle12,
          ),
          const SizedBox(
            width: 8,
          ),
        ],
      ),
    );
  }
}
