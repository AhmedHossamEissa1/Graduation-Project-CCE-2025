import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomControls extends StatelessWidget {
  const CustomControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(Assets.assetsImagesSpeechInActivePlaySound),
        ),
        Card(
          color: const Color(0xffA8A8A8),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "Download",
                  style: Styles.textStyle14
                      .copyWith(color: const Color(0xff1B1437)),
                ),
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(Assets.assetsImagesSpeechDownload),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
