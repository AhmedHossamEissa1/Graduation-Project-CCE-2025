import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PlayVideoWidget extends StatelessWidget {
  const PlayVideoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30, top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            Assets.assetsImagesHomePlayVideo,
            width: 28,
          ),
          const SizedBox(
            width: 20,
          ),
          Text(
            S.of(context).watchVideo,
            style: const TextStyle(
                color: Color(0xffE974D0),
                fontSize: 20,
                decoration: TextDecoration.underline,
                decorationColor: Color(0xffE974D0)),
          )
        ],
      ),
    );
  }
}
