import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/sound_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetectionViewBody extends StatelessWidget {
  final List<SoundCardModel> soundCards = [
    SoundCardModel(
      color: Colors.red,
      title: 'مشريبتش من نيلها طب جربت تغنيلها',
      fakeOrReal: 'Fake',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.green,
      title: 'osidf ssdndsigisngs nsg ng  gueu  euer u eru eveu eru g nerugner',
      fakeOrReal: 'Real',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.red,
      title: 'adasd  afbad fdf ef e fef be feft7wftew f wf b',
      fakeOrReal: 'Fake',
      date: 'December 04,2023 11:27 AM',
    ),
    SoundCardModel(
      color: Colors.green,
      title: 'مشريبتش من نيلها طب جربت تغنيلها',
      fakeOrReal: 'Real',
      date: 'December 04,2023 11:27 AM',
    ),
  ];
  DetectionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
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
                      cardId: "card1",
                      onPressed: () {
                        // log("card id 1");
                        BlocProvider.of<UploadingCubit>(context)
                            .upload("card1");
                        audioPicker();
                      },
                      cardModel: getCardDetectionUploadModel(context),
                      customButton: CustomButton(
                        text: S.of(context).detect,
                      ),
                    ),
                    SizedBox(
                      height: screenheight * 0.025,
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).results,
                              style: Styles.textStyle16
                                  .copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              S.of(context).clearAll,
                              style: Styles.textStyle16.copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: screenheight * 0.03,
                        ),
                        getsoundCard(
                          context,
                          soundCards[0].fakeOrReal,
                          soundCardModel: soundCards[0],
                        ),
                        SizedBox(
                          height: screenheight * 0.025,
                        ),
                        getsoundCard(
                          context,
                          soundCards[1].fakeOrReal,
                          soundCardModel: soundCards[1],
                        ),
                        SizedBox(
                          height: screenheight * 0.025,
                        ),
                        getsoundCard(
                          context,
                          soundCards[2].fakeOrReal,
                          soundCardModel: soundCards[2],
                        ),
                        SizedBox(
                          height: screenheight * 0.025,
                        ),
                        getsoundCard(
                          context,
                          soundCards[3].fakeOrReal,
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
