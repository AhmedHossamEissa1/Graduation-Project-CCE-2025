import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

void buildSuccessSnackBar(BuildContext context, String text,
    {Color color = Colors.green}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: color,
      content: Text(
        text,
        style: Styles.textStyle16Bold,
      ),
    ),
  );
}
