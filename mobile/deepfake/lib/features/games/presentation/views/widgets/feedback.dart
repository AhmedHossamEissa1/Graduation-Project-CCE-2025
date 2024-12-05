import 'package:flutter/material.dart';
import '../../manager/gaming/game_state.dart';

class FeedbackWidget extends StatelessWidget {
  final GameState state;
  final VoidCallback onRestart;
  final VoidCallback onNextRound;

  const FeedbackWidget({
    super.key,
    required this.state,
    required this.onRestart,
    required this.onNextRound,
  });

  @override
  Widget build(BuildContext context) {
    // Show feedback for 1 second and then call onNextRound
    if (state.feedback.isNotEmpty && !state.gameFinished) {
      Future.delayed(const Duration(seconds: 1), () {
        onNextRound();
      });
    }

    return Column(
      children: [
        if (state.gameFinished)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ElevatedButton(
              onPressed: onRestart,
              child: const Text('Restart Game'),
            ),
          ),
        const SizedBox(height: 2),
        if (state.feedback.isNotEmpty )
          AnimatedOpacity(
            opacity: 1.0,
            duration: const Duration(seconds: 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  state.isCorrect! ? Icons.check_circle : Icons.cancel,
                  color: state.isCorrect! ? Colors.green : Colors.red,
                  size: 38,
                ),
                const SizedBox(width: 8),
                Material(
                  color: Colors.transparent,
                  child: Text(
                    state.feedback,
                    style: TextStyle(
                      color: state.isCorrect! ? Colors.green : Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

      ],
    );
  }
}