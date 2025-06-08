import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/data/models/dropdown_entry.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class CustomDropdownMenu extends StatefulWidget {
  const CustomDropdownMenu({super.key, required this.onchanged});

  final ValueChanged<String> onchanged;

  @override
  State<CustomDropdownMenu> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenu> {
  final List<DropdownEntry> entries = [
    DropdownEntry(
      id: "1",
      name: S.current.aboHafeeza,
      imagePath: Assets.assetsImagesAbo7afiza,
    ),
    DropdownEntry(
      id: "2",
      name: S.current.aboZaid,
      imagePath: Assets.assetsImagesAbozaid,
    ),
    DropdownEntry(
      id: "3",
      name: S.current.amrAdeeb,
      imagePath: Assets.assetsImagesAmrAdeeb,
    ),
    DropdownEntry(
      id: "4",
      name: S.current.elda7i7,
      imagePath: Assets.assetsImagesElda7i7,
    ),
    DropdownEntry(
      id: "5",
      name: S.current.elGayar,
      imagePath: Assets.assetsImagesElgayar,
    ),
    DropdownEntry(
      id: "6",
      name: S.current.lamis,
      imagePath: Assets.assetsImagesLamis,
    ),
    DropdownEntry(
      id: "7",
      name: S.current.mona,
      imagePath: Assets.assetsImagesMona,
    ),
    DropdownEntry(
      id: "8",
      name: S.current.osta,
      imagePath: Assets.assetsImages3bdo,
    ),
    DropdownEntry(
      id: "9",
      name: S.current.ramadan,
      imagePath: Assets.assetsImagesRamadan,
    ),
    DropdownEntry(
      id: "10",
      name: S.current.sery,
      imagePath: Assets.assetsImagesSery,
    ),
    DropdownEntry(
      id: "11",
      name: S.current.aboTreka,
      imagePath: Assets.assetsImagesAboTreka,
    ),

      DropdownEntry(
      id: "12",
      name: "3lama",
      imagePath: Assets.assetsImagesAboTreka,
    ),
  ];

  String? selectedValue;
  @override
  void initState() {
    super.initState();
    selectedValue = entries[0].id;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedValue,
      dropdownColor: Colors.grey[800],
      underline: const SizedBox(),

      // 1) the items in the menu
      items: entries.map((e) {
        return DropdownMenuItem<String>(
          value: e.id,
          child: Row(
            children: [
              Image.asset(e.imagePath, width: 24, height: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  e.name,
                  style: Styles.textStyle12.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),

      // 2) how the selected value looks when the menu is closed
      selectedItemBuilder: (context) {
        return entries.map((e) {
          return Row(
            children: [
              Image.asset(e.imagePath, width: 24, height: 24),
              const SizedBox(width: 8),
              Text(e.name,
                  style: Styles.textStyle16Bold.copyWith(
                    color: Colors.white,
                  )),
            ],
          );
        }).toList();
      },

      onChanged: (value) {
        setState(() => selectedValue = value);
        if (value != null) widget.onchanged(value);
      },
    );
  }
}
