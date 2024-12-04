import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed, required this.text,
  });

  final VoidCallback? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.065,
      width: MediaQuery.sizeOf(context).width * 0.78,
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          backgroundColor: const WidgetStatePropertyAll(
            kPrimaryTextColor,
          ),
        ),
        onPressed: () {
          if (onPressed != null) {
            onPressed!();
          }
        },
        child: Text(
          text,
          style: Styles.textStyle14.copyWith(
            color: const Color(0xff502075),
          ),
        ),
      ),
    );
  }
}

class CustomGameButton extends StatelessWidget {
  final String text;
  final Color color;
  const CustomGameButton({super.key, required this.text , required this.color });

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: MediaQuery.of(context).size.width * 0.37, // 37% of screen width
      height: MediaQuery.of(context).size.height * 0.055, // 5.5% of screen height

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
