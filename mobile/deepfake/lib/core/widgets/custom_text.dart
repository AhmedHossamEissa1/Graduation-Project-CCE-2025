import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomHeaderGameViewText extends StatelessWidget {
  final String text;
  const CustomHeaderGameViewText({super.key , required this.text});
  @override
  Widget build(BuildContext context) {
    return  Material(
      color: Colors.transparent,
      child: Text(
        text,
        style: Styles.textStyle16
      ),
    );
  }
}

class CustomRegularGameViewText extends StatelessWidget {
  final String text;
  const CustomRegularGameViewText({super.key , required this.text});
  @override
  Widget build(BuildContext context) {
    return  Material(
      color: Colors.transparent,
      child: Text(
        text,
        style: Styles.textStyle14Regular
      ),
    );
  }
}
