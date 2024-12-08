import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RecordPlayControls extends StatelessWidget {
  const RecordPlayControls({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Audio Reording",
          style: Styles.textStyle14.copyWith(
            color: const Color(0xff0F1D45),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(Assets.assetsImagesRecordPlaySound),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(Assets.assetsImagesRecordNewRecord),
            ),
          ],
        )
      ],
    );
  }
}
