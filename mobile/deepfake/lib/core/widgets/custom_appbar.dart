import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent, // Transparent AppBar
      elevation: 0, // Remove shadow

      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(
                Icons.menu,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              GradientText(
                style: Styles.textStyle18,
                text: 'AUDIO DEEP FAKE',
                gradient: const LinearGradient(colors: [
                  Color(0XFF36CCBB),
                  Color(0XFF8865F8),
                ]),
              ),
            ],
          ),
          const Row(
            children: [
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(
                  Icons.account_circle,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 5),
                child: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
