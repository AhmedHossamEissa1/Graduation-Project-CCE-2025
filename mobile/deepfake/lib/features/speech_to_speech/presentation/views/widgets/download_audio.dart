import 'dart:io';

import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path_provider/path_provider.dart';

class DownloadAudio extends StatelessWidget {
  const DownloadAudio({
    super.key,
    this.voiceModel,
  });
  final VoiceModel? voiceModel;
  

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 4),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
          color: kPrimaryColor),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          children: [
            Text(
              S.of(context).Download,
              style: Styles.textStyle14.copyWith(
                color: const Color(0xff1B1437),
              ),
            ),
            IconButton(
              onPressed: () async {
                // final directory = await getApplicationDocumentsDirectory();
                // final filePath = '${directory.path}/${voiceModel!.title}.wav';
                // final file = File(filePath);
                //  await file.writeAsBytes(bytes);

              },
              icon: SvgPicture.asset(Assets.assetsImagesSpeechDownload),
            ),
          ],
        ),
      ),
    );
  }
}
