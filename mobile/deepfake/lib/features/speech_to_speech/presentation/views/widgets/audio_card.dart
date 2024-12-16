import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_inner_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AudioCard extends StatelessWidget {
  const AudioCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(16),
        ),
        gradient: isDarkMode ? kGradientCardDarkMode : kGradientCardLightMode,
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
