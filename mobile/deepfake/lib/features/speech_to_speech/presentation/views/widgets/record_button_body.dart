import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RecordButtonBody extends StatelessWidget {
  const RecordButtonBody({
    super.key,
    required this.text,
  });
  final String text;
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.assetsImagesSpeechLiveRecord,
          colorFilter: isDarkMode
              ? const ColorFilter.mode(
                  Color(0xff0F1D45),
                  BlendMode.srcIn,
                )
              : null,
        ),
        const SizedBox(
          width: 8,
        ),
        Text(
          text,
          style: Styles.textStyle16.copyWith(
            color: const Color(0xff0F1D45),
          ),
        ),
      ],
    );
  }
}
