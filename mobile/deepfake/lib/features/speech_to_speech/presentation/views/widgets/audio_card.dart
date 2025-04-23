import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/audio_inner_card.dart';
import 'package:flutter/material.dart';

class AudioCard extends StatelessWidget {
  const AudioCard({
    super.key,
    required this.title,
    this.voiceModel,
  });

  final String title;
  final VoiceModel? voiceModel;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(16),
        ),
        gradient: isDarkMode ? kGradientCardDarkMode : kGradientCardLightMode,
      ),
      child: Column(
        children: [
          kSizedBox16,
          Text(
            title,
            // title.split(".")[0],
            style: Styles.textStyle16Bold,
          ),
          kSizedBox16,
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AudioInnerCard(voiceModel: voiceModel),
                // IconButton(
                //   onPressed: () => onclose(false),
                //   icon: SvgPicture.asset(Assets.assetsImagesSpeechCancelIcon),
                // )
              ],
            ),
          ),
          kSizedBox16,
        ],
      ),
    );
  }
}
