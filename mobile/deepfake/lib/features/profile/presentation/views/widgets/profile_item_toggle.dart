import 'dart:developer';

import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

class ProfileItemToggle extends StatefulWidget {
  final String txt;
  final IconData icon;
  final void Function()? onTap;

  const ProfileItemToggle(
      {super.key, required this.txt, required this.icon, required this.onTap});

  @override
  State<ProfileItemToggle> createState() => _ProfileItemToggleState();
}

class _ProfileItemToggleState extends State<ProfileItemToggle> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    // bool isEnglish = Localizations.localeOf(context).languageCode == 'en';
    double screenWidth = MediaQuery.of(context).size.width;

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
                widget.icon,
                color: Colors.white,
              ),
              SizedBox(
                width: screenWidth * 0.03,
              ),
              Text(
                widget.txt,
                style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w400),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Transform.scale(
              scale: 1, // Adjust the size of the switch
              child: Switch(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                  log("press language changer in the profile item");
                  if (widget.onTap != null) {
                    widget.onTap!();
                  }
                },
                activeTrackColor:
                    Colors.purple.shade700, // Background when ON
                activeColor: Colors.white, // Thumb color when ON
                inactiveTrackColor: Colors.grey, // Background when OFF
                inactiveThumbColor: Colors.white, // Thumb color when OFF
              ),
            ),
          ),
        ],
      ),
    );
  }
}
