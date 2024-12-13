import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_images.dart';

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
            S.of(context).PlayOriginalAudio,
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
