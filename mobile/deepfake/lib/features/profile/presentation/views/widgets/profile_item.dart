import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  final String txt;
  final IconData icon;
 final void Function()? onTap;
  const ProfileItem({super.key, required this.txt, required this.icon,required this.onTap});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: screenWidth * 0.05,
              ),
              Icon(
                icon,
                color: Colors.white,
              ),
              SizedBox(
                width: screenWidth * 0.03,
              ),
              Text(
                txt,
                style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w400),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: onTap,
              child: Icon(
                Icons.keyboard_arrow_right,
                size: 30,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
