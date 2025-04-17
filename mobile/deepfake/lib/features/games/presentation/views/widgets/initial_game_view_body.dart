import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/games/presentation/views/widgets/test_soud_player.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../generated/l10n.dart';

class InitialGameViewBody extends StatelessWidget {
  const InitialGameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomAppbar(),
        const SizedBox(
          height: 30,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFCB26E7).withOpacity(0.1),
                  const Color(0xFFE664A0).withOpacity(0.1),
                ],
                stops: const [0.01, 0.59],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                // Positioned.fill ensures the ShaderMask covers the entire container
                Positioned.fill(
                  child: ShaderMask(
                    // shaderCallback defines the gradient for the border
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [
                        Color(0xFFCB26E7),
                        Color(0xFFE664A0),
                      ],
                      stops: [0.01, 0.59],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  // Using RichText to apply different styles to parts of the text
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        // First part of the text with semi-bold style and font size 18
                        TextSpan(
                         // text: "Welcome to the Audio Deepfake Challenge!\n",
                          text: S.of(context).welcometotheAudioDeepfakeChallenge,
                          style: Styles.textStyle18Game, // Semi-bold
                        ),
                        // Remaining part of the text with regular style and font size 14
                        TextSpan(
                          // text:
                          //     "In this exciting game, you will put your skills to the test by determining whether audio recordings are real or deep fakes.\n"
                          //     "Are you ready to challenge the AI?\n"
                          //     "Click the \"Next\" button to listen, then decide if the audio is real or fake. Each round counts towards your score.",
                          //
                          text: S.of(context).gameDescription,
                          style: Styles.textStyle14Regular,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 18,
        ),
        Text(
         // "Can You Detect the Audio Deep fake?",
          S.of(context).canYouDetecttheAudioDeepfake,
          style: Styles.textStyle18GameBold,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
            //"Challenge the AI and test your skills!?",
         S.of(context).challengetheAIandtestyourskills,
            style: Styles.textStyle16Regular),
        kSizedBox16,
        Container(
          width: MediaQuery.sizeOf(context).width * 0.56,
          height: MediaQuery.sizeOf(context).height * 0.055,
          // Using a gradient for the button background
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFCB26E7),
                Color(0xFFE664A0),
              ],
              stops: [0.01, 0.59],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  Colors.transparent, // Make button background transparent
              shadowColor: Colors.transparent, // Remove shadow
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              GoRouter.of(context).push(AppRouter.kGameViewBody);
              // Navigator.push(context,
              // MaterialPageRoute(builder: (context) => const Testing()));
              // GoRouter.of(context).go(AppRouter.kGameViewBody);
            },
            child: Text(
              //'Start the Challenge!',
              S.of(context).starttheChallenge,
              style: Styles.textStyle16Bold,
            ),
          ),
        ),
      ],
    );
  }
}
