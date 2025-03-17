import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

void buildSucessSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: const Color(0xff2D6A4F),
      content: Text(
        text,
        style: Styles.textStyle16Bold,
      ),
    ),
  );
}
