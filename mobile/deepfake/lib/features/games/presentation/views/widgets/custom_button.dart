import 'package:deepfake/features/games/presentation/views/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomGameButton extends StatelessWidget {
  final String text;
  final Color color;
  const CustomGameButton({super.key, required this.text , required this.color });

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: 152,
      height: 48 ,
      // Using a gradient for the button background
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent, // Make button background transparent
          shadowColor: Colors.transparent, // Remove shadow
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: (){
          //   GoRouter.of(context).go(AppRouter.kGameViewBody);
        },

        child: CustomHeaderGameViewText(text: text),
      ),
    );
  }
}
