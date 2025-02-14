import 'package:auto_size_text/auto_size_text.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:flutter/material.dart';

class SoundCard extends StatelessWidget {
  final SoundCardModel soundCardModel;
  const SoundCard({
    super.key,
    required this.soundCardModel,
  });

  @override
  Widget build(BuildContext context) {
    bool isArabic = Localizations.localeOf(context).languageCode == 'en';
    double screenWidth = MediaQuery.sizeOf(context).width;
    double screenheight = MediaQuery.sizeOf(context).height;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
          height: screenheight * .13,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: soundCardModel.color,
                    borderRadius: isArabic
                        ? BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10))
                        : BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10))),
                width: screenWidth * 0.05,
              ),
              IconButton(
                  onPressed: () {},
                  icon: Image.asset(Assets.assetsImagesCarbonPlayFilled)),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: screenWidth * 0.35,
                    child: AutoSizeText(
                      style: TextStyle(color: Colors.black),
                      soundCardModel.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(
                    width: screenWidth * 0.35,
                    child: AutoSizeText(
                      style: const TextStyle(
                          color: Color(0xff464646), fontSize: 10),
                      soundCardModel.date,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30, left: 5),
                child: Row(
                  children: [
                    Container(
                      child: Center(
                          child: Text(
                        soundCardModel.fakeOrReal,
                        style: Styles.textStyle14,
                      )),
                      width: screenWidth * 0.15,
                      height: screenWidth * 0.075,
                      decoration: BoxDecoration(
                          color: soundCardModel.color,
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    IconButton(
                        onPressed: () {}, icon: const Icon(Icons.delete)),
                  ],
                ),
              )
            ],
          )),
    );
  }
}
