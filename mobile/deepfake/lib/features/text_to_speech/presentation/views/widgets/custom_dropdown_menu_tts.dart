import 'dart:developer';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../generated/l10n.dart';

class CustomDropdownMenuTTS extends StatefulWidget {
  const CustomDropdownMenuTTS({Key? key, required this.onchanged}) : super(key: key);

  final ValueChanged<String> onchanged;

  @override
  State<CustomDropdownMenuTTS> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenuTTS> {
  String? selectedItem;
  final String placeholderImage = "https://via.placeholder.com/150";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Retrieve the localized list of items.
    final List<String> localizedItems = [
      S.of(context).anwarElsadat,
      S.of(context).amrAdeeb,
      S.of(context).medhatShalaby,
      S.of(context).ibrahimFayek,
    ];
    // If selectedItem is either not set or not in the updated list (due to language change),
    // set it to the first item.
    if (selectedItem == null || !localizedItems.contains(selectedItem)) {
      setState(() {
        selectedItem = localizedItems[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Define the localized values
    final List<String> items = [
      S.of(context).anwarElsadat,
      S.of(context).amrAdeeb,
      S.of(context).medhatShalaby,
      S.of(context).ibrahimFayek,
    ];

    // If selectedItem is null (first build), initialize it to the first item.
    selectedItem ??= items[0];

    // Map images to the corresponding localized values.
    final Map<String, String> itemImages = {
      S.of(context).anwarElsadat:
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAA6mo8bhQP-93bZ154tBWaF5yeEOyGAGjkA&s",
      S.of(context).amrAdeeb:
      "https://media0075.elcinema.com/uploads/_315x420_efd9a484d0288e5d0910dcceb65c949ce6a48d4b7c6ce9a9a0a35a6e79a16568.jpg",
      S.of(context).medhatShalaby:
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWB2P2dfblNWWz-REeiFluxVq5aobRSy8ujA&s",
      S.of(context).ibrahimFayek:
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmtdJOEHlD3rm2iMvQEdNlZMFPcL16dpB5ZA&s",
    };

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.06,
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
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButton<String>(
              underline: const SizedBox(),
              iconEnabledColor: kPrimaryColor,
              dropdownColor: Colors.grey,
              value: selectedItem,
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(itemImages[item]!),
                        onBackgroundImageError: (_, __) {
                          setState(() {
                            itemImages[item] = placeholderImage;
                          });
                        },
                        radius: 12,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item,
                        style: item == selectedItem
                            ? Styles.textStyle12Weight600
                            : Styles.textStyle12Weight600.copyWith(color: Colors.black),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (item) {
                setState(() {
                  selectedItem = item;
                });
                if (item != null) {
                  widget.onchanged(item);
                  log(item);
                } else {
                  log("Item selected is null");
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
