import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_cards.dart';
import 'package:flutter/material.dart';

class SpeechViewBody extends StatelessWidget {
  const SpeechViewBody({super.key, this.recordPath});
  final String? recordPath;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const CustomAppbar(),
          kSizedBox73,
          MainBackground(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kSizedBox16,
                const Padding(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  child: CustomDropdownMenu(),
                ),
                MainCards(
                  recordPath: recordPath,
                ),
              ],
            ),
          ),
          kSizedBox73,
        ],
      ),
    );
  }
}
