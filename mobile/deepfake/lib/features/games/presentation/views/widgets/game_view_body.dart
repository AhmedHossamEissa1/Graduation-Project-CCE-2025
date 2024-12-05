import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class GameViewBody extends StatelessWidget {

  GameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomAppbar(),
        kSizedBox73,
        const Padding(
          padding: const EdgeInsets.all(16.0),
          child:
          CustomHeaderGameViewText(text:
          'Score: 4/5'
          ),
        ),
        Center(
          child: Column(
            //  crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomHeaderGameViewText(text:
              'Round 0 of 5'
              ),
              const SizedBox(
                height: 10,
              ),
              const CustomRegularGameViewText(
                  text: "Can you identify if this audio is real or fake?"
              ),
              const SizedBox(
                height: 20,
              ),
                Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomGameButton(
                      text: 'Real',
                      color: Colors.green,
                  onPressed: () {
                        print('Real');
        }
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  CustomGameButton(
                      text: 'Fake',
                      color: Colors.red,
                    onPressed: () {
                        print('Fake');
                    },

                  )
                ],
              ),
              // const SizedBox(
              //   height: 10,
              // ),


              // SoundPlayer Widget for testing
              const  Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Material(
                  color: Colors.transparent,
                  child: const SoundPlayer(
                      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'
                  ),
                ),
              ),
              kSizedBox16,



            ],
          ),
        )
      ],
    );
  }
}