import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AudioPlayPause extends StatelessWidget {
  const AudioPlayPause({
    super.key,
    required this.icon,
  });

  final String icon;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: kPrimaryColor,
      child: SvgPicture.asset(
        icon,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
    );
  }
}
