import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/games/presentation/views/widgets/custom_button.dart';
import 'package:deepfake/features/games/presentation/views/widgets/custom_text.dart';
import 'package:deepfake/features/games/presentation/views/widgets/sound_player.dart';
import 'package:flutter/material.dart';

class GameViewBody extends StatelessWidget {
  const GameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const CustomAppbar(),
        kSizedBox73,
       Padding(
         padding: const EdgeInsets.all(16.0),
         child: const CustomHeaderGameViewText(text:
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
                  Container(
                    width: 152,
                    height: 48 ,
                    // Using a gradient for the button background
                    decoration: BoxDecoration(
                     color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent, // Make button background transparent
                        shadowColor: Colors.transparent, // Remove shadow
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: (){
                     //   GoRouter.of(context).go(AppRouter.kGameViewBody);
                      },

                      child: Text(
                        'Real',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                 const CustomGameButton(
                      text: 'Fake',
                      color: Colors.red
                  )
                ],
              ),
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


            ],
          ),
        )
      ],
    );
  }
}
