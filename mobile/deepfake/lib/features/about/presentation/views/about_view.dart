import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/about/presentation/views/widgets/about_view_body.dart';
import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return const GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: AboutViewBody(),
        ),
      ),
    );
  }
}
