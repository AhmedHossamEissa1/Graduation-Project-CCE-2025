import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

void buildErrorBar(BuildContext context, String messgae) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: const Color(0xffC72C41),
      content: Text(messgae, style: Styles.textStyle16Bold),
    ),
  );
}
