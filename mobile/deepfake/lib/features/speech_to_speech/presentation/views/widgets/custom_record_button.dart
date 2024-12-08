import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';

class CustomRecordButton extends StatelessWidget {
  const CustomRecordButton({
    super.key,
    this.shadows = const [
      BoxShadow(
        color: Color.fromARGB(255, 212, 212, 212),
        blurRadius: 10,
        offset: Offset(0, 0),
      ),
    ],
    this.color = kPrimaryColor,
    required this.onPressed,
    required this.child,
  });

  final List<BoxShadow>? shadows;
  final Color? color;
  final void Function()? onPressed;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: shadows,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color, // Set the background color
            elevation: 0, // Disable default elevation to avoid stacking shadows
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {},
          child: child,
        ),
      ),
    );
  }
}
