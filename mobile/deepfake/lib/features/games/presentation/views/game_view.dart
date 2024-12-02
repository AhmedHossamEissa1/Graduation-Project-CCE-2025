import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/games/presentation/views/widgets/initial_game_view_body.dart';
import 'package:flutter/material.dart';

class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
     body: GradientBackground(
         child: SafeArea(
             child: InitialGameViewBody(),
         ),
     ),
    );
  }
}