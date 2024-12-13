import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DownloadAudio extends StatelessWidget {
  const DownloadAudio({
    super.key,
  });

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
              onPressed: () {},
              icon: SvgPicture.asset(Assets.assetsImagesSpeechDownload),
            ),
          ],
        ),
      ),
    );
  }
}
