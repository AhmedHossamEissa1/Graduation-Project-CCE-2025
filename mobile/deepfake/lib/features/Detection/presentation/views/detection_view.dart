import 'package:deepfake/core/utils/models/audio_model.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/detection_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class DetectionView extends StatelessWidget {
  const DetectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
          child: SafeArea(
        child: BlocProvider(
          create: (context) => DetectionCubit(),
          // create: (context) => DetectionCubit(Hive.box<AudioModel>('audioBox')),
          child: DetectionViewBody(),
        ),
      )),
    );
  }
}
