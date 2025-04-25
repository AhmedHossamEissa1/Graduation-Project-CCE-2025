import 'dart:developer';

import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_cards.dart';
import 'package:flutter/material.dart';

class SpeechViewBody extends StatefulWidget {
  const SpeechViewBody({super.key});

  @override
  State<SpeechViewBody> createState() => _SpeechViewBodyState();
}

class _SpeechViewBodyState extends State<SpeechViewBody> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  String charId = "1";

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
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: CustomDropdownMenu(
                    onchanged: (value) {
                      charId = value;
                      log(value.toString());
                      setState(() {
                        charId = value;
                      });
                    },
                  ),
                ),
                MainCards(
                  characterId: charId,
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
