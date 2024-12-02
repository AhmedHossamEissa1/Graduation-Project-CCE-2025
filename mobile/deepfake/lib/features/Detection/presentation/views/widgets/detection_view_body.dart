import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_button.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/sound_card.dart';
import 'package:flutter/material.dart';

class DetectionViewBody extends StatelessWidget {
  final List<SoundCardModel> soundCards = [
    SoundCardModel(
      color: Colors.red,
      title: 'مشريبتش من نيلها طب جربت تغنيلها',
      fakeOrReal: 'Fake!',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.green,
      title: 'osidf ssdndsigisngs nsg ng  gueu  euer u eru eveu eru g nerugner',
      fakeOrReal: 'Real!',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.red,
      title: 'adasd  afbad fdf ef e fef be feft7wftew f wf b',
      fakeOrReal: 'Fake!',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.green,
      title: 'مشريبتش من نيلها طب جربت تغنيلها',
      fakeOrReal: 'Real!',
      date: 'December 04,2023 11:27 AM',
    ),
  ];
  DetectionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: Column(
        children: [
          const CustomAppbar(),
          Padding(
            padding:
                const EdgeInsets.only(top: 20, left: 10, right: 10, bottom: 30),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff18183A).withOpacity(0.3),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                child: Column(
                  children: [
                    CustomCard(
                      onPressed: () {},
                      cardModel: kCardUploadModel,
                      isButton: true,
                      customButton: const CustomButton(),
                    ),
                    const SizedBox(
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
                        const SizedBox(
                          height: 30,
                        ),
                        SoundCard(
                          soundCardModel: soundCards[0],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SoundCard(
                          soundCardModel: soundCards[1],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SoundCard(
                          soundCardModel: soundCards[2],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SoundCard(
                          soundCardModel: soundCards[3],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
