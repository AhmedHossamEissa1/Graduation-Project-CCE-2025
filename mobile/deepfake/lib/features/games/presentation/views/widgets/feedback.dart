import 'package:flutter/material.dart';
import '../../../../../core/utils/styles.dart';
import '../../../../../generated/l10n.dart';
import '../../manager/gaming/game_state.dart';

class FeedbackWidget extends StatefulWidget {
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
  State<FeedbackWidget> createState() => _FeedbackWidgetState();
}

class _FeedbackWidgetState extends State<FeedbackWidget> {
  bool _showFeedback = true;

  @override
  void didUpdateWidget(covariant FeedbackWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reset feedback visibility when feedback changes
    if (widget.state.feedback.isNotEmpty &&
        oldWidget.state.feedback != widget.state.feedback) {
      setState(() {
        _showFeedback = true;
      });

      // Handle feedback timing
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _showFeedback = false;
          });

          if (!widget.state.gameFinished) {
            widget.onNextRound();
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Show Restart button only when the game is finished
        if (widget.state.gameFinished)
          Container(
            width: MediaQuery.sizeOf(context).width * 0.42,
            height: MediaQuery.sizeOf(context).height * 0.055,
            // Using a gradient for the button background
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFCB26E7),
                  Color(0xFFE664A0),
                ],
                stops: [0.01, 0.59],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.transparent, // Make button background transparent
                shadowColor: Colors.transparent, // Remove shadow
                // shape: RoundedRectangleBorder(
                //   borderRadius: BorderRadius.circular(10),
                // ),
              ),
              onPressed: () {
                widget.onRestart();
              },
              child: Text(
               // 'Restart Game',
                S.of(context).restartGame,
                style: Styles.textStyle16Bold,
              ),
            ),
          ),
        const SizedBox(height: 8),
        if (_showFeedback && widget.state.feedback.isNotEmpty)
          AnimatedOpacity(
            opacity: 1.0,
            duration: const Duration(seconds: 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  widget.state.isCorrect! ? Icons.check_circle : Icons.cancel,
                  color: widget.state.isCorrect! ? Colors.green : Colors.red,
                  size: 38,
                ),
                const SizedBox(width: 8),
                Material(
                  color: Colors.transparent,
                  child: Text(
                    widget.state.feedback,
                    style: TextStyle(
                      color:
                          widget.state.isCorrect! ? Colors.green : Colors.red,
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
