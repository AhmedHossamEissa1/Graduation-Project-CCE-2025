import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';

class CheckIcon extends StatefulWidget {
  final ValueNotifier<bool> controller; // Required controller

  const CheckIcon({super.key, required this.controller});

  @override
  State<CheckIcon> createState() => _CheckIconState();
}

class _CheckIconState extends State<CheckIcon> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        widget.controller.value = !widget.controller.value; // Toggle value
      },
      child: ValueListenableBuilder<bool>(
        valueListenable: widget.controller,
        builder: (context, isChecked, child) {
          return Container(
            width: screenWidth * 0.075,
            height: screenHeight * 0.04,
            decoration: BoxDecoration(
              gradient: kGradientButton,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Center(
              child: isChecked
                  ? const Icon(Icons.check,
                      color: Colors.white) // Show checkmark
                  : const SizedBox.shrink(), // Empty when unchecked
            ),
          );
        },
      ),
    );
  }
}
