import 'dart:developer';

import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdownMenuTTS extends StatefulWidget {
  const CustomDropdownMenuTTS({super.key, required this.onchanged});

  final ValueChanged<String> onchanged;

  @override
  State<CustomDropdownMenuTTS> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenuTTS> {
  final List<String> items = const [
    "Anwar El Sadat",
    "Amr Adeeb",
    "Medhat Shalaby",
    "Ibrahim Fayek"
  ];


  String? selectedItem = "Anwar El Sadat";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.06,
      width: MediaQuery.sizeOf(context).width * 0.5,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SvgPicture.asset(Assets.assetsImagesSpeechMicSmall),
          const SizedBox(
            width: 8,
          ),
          DropdownButton<String>(
            underline: const SizedBox(),
            iconEnabledColor: kPrimaryColor,
            dropdownColor: Colors.grey,
            value: selectedItem,
            items: items
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: item == selectedItem
                          ? Styles.textStyle12Weight600
                          : Styles.textStyle12Weight600
                              .copyWith(color: Colors.black),
                    ),
                  ),
                )
                .toList(),
            onChanged: (item) {
              setState(() => selectedItem = item);
              if (item != null) {
                //take the selected item and send it to the parent widget
                widget.onchanged(item);
                log(item);
              } else {
                log("ssss");
              }
            },
          )
        ],
      ),
    );
  }
}
