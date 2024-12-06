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
    // Show feedback for 1 second and then call onNextRound or show restart if game is finished
    if (state.feedback.isNotEmpty) {
      if (state.gameFinished) {
        // For the last round, show feedback for 1 second and then clear feedback
        Future.delayed(const Duration(seconds: 1), () {
          //state.copyWith(feedback: '');
          // Use the onRestart callback to trigger UI update and clear feedback
         //  onNextRound();
        });
      }
      else {
        // For other rounds, show feedback for 1 second before proceeding to the next round
        Future.delayed(const Duration(seconds: 1), () {
          onNextRound();
        });
      }
    }

    return Column(
      children: [
        // Display Restart Game button only when the game is finished
        if (state.gameFinished)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              children: [
                ElevatedButton (
                  onPressed: onRestart,
                  child: const Text('Restart Game'),

                ),
                const SizedBox(height: 8),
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
            ),
          ),
        const SizedBox(height: 2),

        // Show feedback for all rounds
        if (state.feedback.isNotEmpty && !state.gameFinished)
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