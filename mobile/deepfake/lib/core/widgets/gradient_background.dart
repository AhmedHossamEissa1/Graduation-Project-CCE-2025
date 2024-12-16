import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: isDarkMode
            ? const LinearGradient(
                colors: [
                  Color(0xFF000000), // Adjusted for dark mode
                  Color(0xFF1A1A1A),
                  Color(0xFF333333),
                  Color(0xFF4D4D4D),
                  Color(0xFF666666),
                ],
                begin: Alignment(-3.6, 0),
                end: Alignment.topRight,
              )
            : const LinearGradient(
                colors: [
                  Color(0xFF070F40),
                  Color(0xFF111F46),
                  Color(0xFF351444),
                  Color(0xFF5C1C55),
                  Color(0xFF7C2066),
                ],
                begin: Alignment(-3.6, 0),
                end: Alignment.topRight,
              ),
      ),
      child: child,
    );
  }
}
