import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_upload_card.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/sound_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetectionViewBody extends StatelessWidget {
  const DetectionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppbar(),
        Padding(
          padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
          child: Container(
            decoration: BoxDecoration(
                color: Color(0xff18183A).withOpacity(0.3),
                borderRadius: BorderRadius.circular(30)),
            child: Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: Column(
                children: [
                  CustomUploadCard(),
                  SizedBox(
                    height: 20,
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Results",
                            style: Styles.textStyle16
                                .copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Clear All",
                            style: Styles.textStyle16.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.white),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      SoundCard(
                        color: Colors.red,
                        title:
                            'adsf ie fiwfwifwfiwegfwergwi gwngfw irgwri gk rmgir grn  gerngrngrn inrgir',
                        fakeOrReal: 'Fake!',
                        date: 'December 04,2023 11:27 AM',
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      SoundCard(
                        color: Colors.green,
                        title: 'مشريبتش من نيلها طب جربت تغنيلها',
                        fakeOrReal: 'Real!',
                        date: 'December 04,2023 11:27 AM',
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
