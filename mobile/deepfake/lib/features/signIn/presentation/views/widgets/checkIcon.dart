import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';

class CheckIcon extends StatefulWidget {
  const CheckIcon({Key? key}) : super(key: key);

  @override
  State<CheckIcon> createState() => _CheckIconState();
}

class _CheckIconState extends State<CheckIcon> {
  bool flag = true;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        setState(() {
          flag = !flag; // Toggle the flag value
        });
      },
      child: Container(
        width: screenWidth * 0.075,
        height: screenHeight * 0.04,
        decoration: BoxDecoration(
          gradient: kGradientButton,
          borderRadius: BorderRadius.circular(3),
        ),
        child: Center(
          child: flag
              ? const SizedBox.shrink() // Empty space
              : const Icon(
                  Icons.check,
                  color: Colors.white,
                ),
        ),
      ),
    );
  }
}
