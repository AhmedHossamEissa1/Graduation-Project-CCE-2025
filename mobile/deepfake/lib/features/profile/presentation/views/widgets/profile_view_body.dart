import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
        child: Center(
      child: Text("profile"),
    ));
  }
}
