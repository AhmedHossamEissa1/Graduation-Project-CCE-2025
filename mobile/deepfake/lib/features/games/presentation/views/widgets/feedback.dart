import 'package:flutter/material.dart';
import '../../manager/gaming/game_state.dart';

class FeedbackWidget extends StatelessWidget {
  final GameState state;
  final VoidCallback onRestart;

  const FeedbackWidget({
    super.key,
    required this.state,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (state.feedback.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                state.isCorrect! ? Icons.check_circle : Icons.cancel,
                color: state.isCorrect! ? Colors.green : Colors.red,
                size: 38,
              ),
              const SizedBox(width: 2),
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
        if (state.gameFinished)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ElevatedButton(
              onPressed: onRestart,
              child: const Text('Restart Game'),
            ),
          ),
      ],
    );
  }
}
