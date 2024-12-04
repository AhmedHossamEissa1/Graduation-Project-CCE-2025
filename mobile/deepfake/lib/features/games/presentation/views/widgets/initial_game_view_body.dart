import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';




class InitialGameViewBody extends StatelessWidget {
  const InitialGameViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
       const CustomAppbar(),
        const SizedBox(
          height: 30,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30,horizontal: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFCB26E7).withOpacity(0.1),
                  Color(0xFFE664A0).withOpacity(0.1),
                ],
                stops: [0.01, 0.59],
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
                  shaderCallback: (bounds) => LinearGradient(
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
                      text: const TextSpan(
                        children: [
                          // First part of the text with semi-bold style and font size 14
                          TextSpan(
                            text: "Welcome to the Audio Deepfake Challenge!\n",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600, // Semi-bold
                            ),
                          ),
                          // Remaining part of the text with regular style and font size 12
                          TextSpan(
                            text: "In this exciting game, you will put your skills to the test by determining whether audio recordings are real or deep fakes.\n"
                                "Are you ready to challenge the AI?\n"
                                "Click the \"Next\" button to listen, then decide if the audio is real or fake. Each round counts towards your score.",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w400, // Regular
                            ),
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
        const Text("Can You Detect the Audio Deep fake?",
        style: TextStyle(
          fontFamily: 'Poppins',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold),
        ),
       const SizedBox(
          height: 10,
        ),
        const Text("Challenge the AI and test your skills!?",
          style: TextStyle(
              fontFamily: 'Poppins',
              color: Colors.white,
              fontSize: 16,
              ),
        ),
         kSizedBox16,
         Container(
            width: 226,
           height: 46 ,
           // Using a gradient for the button background
           decoration: BoxDecoration(
             gradient: LinearGradient(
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
               backgroundColor: Colors.transparent, // Make button background transparent
               shadowColor: Colors.transparent, // Remove shadow
               shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(10),
               ),
             ),
              onPressed: (){
               GoRouter.of(context).push(AppRouter.kGameViewBody);
              // GoRouter.of(context).go(AppRouter.kGameViewBody);
                },

              child: Text(
                'Start the Challenge!',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),),
         ),
         kSizedBox16,
         CustomButton(text: 'Start'),



      ],
    );
  }
}
