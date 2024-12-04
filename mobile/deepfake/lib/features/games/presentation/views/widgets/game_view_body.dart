import 'package:audioplayers/audioplayers.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';

class GameViewBody extends StatefulWidget {

   GameViewBody({super.key});

  @override
  State<GameViewBody> createState() => _GameViewBodyState();
}

class _GameViewBodyState extends State<GameViewBody> {
  final audioPlayer = AudioPlayer();

  bool isPlaying = false;

  Duration duration = Duration.zero;

  Duration position = Duration.zero;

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
              const  Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomGameButton(
                      text: 'Real',
                      color: Colors.green),
                  SizedBox(
                    width: 20,
                  ),
                  CustomGameButton(
                      text: 'Fake',
                      color: Colors.red
                  )
                ],
              ),
              // const SizedBox(
              //   height: 10,
              // ),


              // SoundPlayer Widget for testing
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Material(
                  color: Colors.transparent,
                  child: SoundPlayer(
                    currentTime: '0:00',
                    totalTime: '1:23',
                    progress: 0.0,
                    isPlaying: false,
                    onPlayPausePressed: () {
                      print('Play/Pause button pressed');
                    },
                    onVolumePressed: () {
                      print('Volume button pressed');
                    },
                  ),
                ),
              ),
              kSizedBox16,
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Material(
                  color: Colors.transparent,
                  child: SoundPlayer(
                    currentTime: '0:00',
                    totalTime: '1:23',
                    progress: 0.0,
                    isPlaying: false,
                    onPlayPausePressed: () {
                      print('Play/Pause button pressed');
                    },
                    onVolumePressed: () {
                      print('Volume button pressed');
                    },
                  ),
                ),
              ),


            ],
          ),
        )
      ],
    );
  }
}