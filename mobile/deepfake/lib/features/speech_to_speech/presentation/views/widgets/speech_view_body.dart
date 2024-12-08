import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_cards.dart';
import 'package:flutter/material.dart';

class SpeechViewBody extends StatelessWidget {
  const SpeechViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        children: [
          CustomAppbar(),
          kSizedBox73,
          MainBackground(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kSizedBox16,
                Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: CustomDropdownMenu(),
                ),
                MainCards(),
              ],
            ),
          ),
          kSizedBox73,
        ],
      ),
    );
  }
}
