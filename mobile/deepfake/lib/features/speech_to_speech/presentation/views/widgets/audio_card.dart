import 'package:auto_size_text/auto_size_text.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:flutter/material.dart';

class AudioCard extends StatelessWidget {
  const AudioCard({
    super.key,
    this.voiceModel,
  });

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
      child: Row(
        children: [
          const SizedBox(
            height: 64,
          ),
          kSizedBox16,
          AutoSizeText(
            maxLines: 1,
            voiceModel == null
                ? "audio_error"
                : _getName(voiceModel!.newVoicePath!),
            // title.split(".")[0],
            style: Styles.textStyle12,
            overflow: TextOverflow.ellipsis,
          ),
          kSizedBox16,
          const Padding(
            padding: EdgeInsets.only(left: 8, right: 16),
            // child: Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     // AudioInnerCard(voiceModel: voiceModel),
            //     // IconButton(
            //     //   onPressed: () => onclose(false),
            //     //   icon: SvgPicture.asset(Assets.assetsImagesSpeechCancelIcon),
            //     // )
            //   ],
            // ),
          ),
          kSizedBox16,
        ],
      ),
    );
  }
}

_getName(String path) {
  final parts = path.split('/');
  return parts.isNotEmpty ? parts.last : path;
}
