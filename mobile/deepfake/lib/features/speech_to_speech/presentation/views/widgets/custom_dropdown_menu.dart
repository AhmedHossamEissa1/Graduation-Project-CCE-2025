import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdownMenu extends StatefulWidget {
  const CustomDropdownMenu({super.key});

  @override
  State<CustomDropdownMenu> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenu> {
  final List<String> items = const [
    "Willaim (Whispring)",
    "Amr Adeeb",
    "Medhat Shalaby"
  ];

  String? selectedItem = "Willaim (Whispring)";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.08,
      width: MediaQuery.sizeOf(context).width * 0.55,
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
            iconEnabledColor: kPrimaryTextColor,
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
            onChanged: (item) => setState(() => selectedItem = item),
          )
        ],
      ),
    );
  }
}
