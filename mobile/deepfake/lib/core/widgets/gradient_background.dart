import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({
    super.key,
    required this.child,
  });

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF070F40),
            Color(0xFF111F46),
            Color(0xFF351444),
            Color(0xFF5C1C55),
            Color(0xFF7C2066),
          ],
          stops: [0.0475, 0.3569, 0.7141, 0.9018, 1.0189], // Match Figma stops
          begin: Alignment(-3.6, 0),
          end: Alignment.topRight,
        ),
      ),
      child: child,
    );
  }
}
