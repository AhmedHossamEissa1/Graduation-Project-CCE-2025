import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RecordButtonBody extends StatelessWidget {
  const RecordButtonBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(Assets.assetsImagesSpeechLiveRecord),
        const SizedBox(
          width: 8,
        ),
        Text(
          "Record",
          style: Styles.textStyle16.copyWith(
            color: const Color(0xff0F1D45),
          ),
        ),
      ],
    );
  }
}
