import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/detection_view_body.dart';
import 'package:flutter/material.dart';

class DetectionView extends StatelessWidget {
  const DetectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: GradientBackground(
          child: SafeArea(
        child: DetectionViewBody(),
      )),
    );
  }
}
