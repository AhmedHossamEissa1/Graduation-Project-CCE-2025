import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

class MemberItem extends StatelessWidget {
  const MemberItem({super.key, required this.image, required this.name});

  final String image;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(image),
        const SizedBox(height: 16),
        Text(name, style: Styles.textStyle18),
        const SizedBox(height: 16),
      ],
    );
  }
}
