import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_text/presentation/view/widgets/main_body.dart';
import 'package:flutter/material.dart';

class SpeechToTextViewBody extends StatelessWidget {
  const SpeechToTextViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const CustomAppbar(),
          kSizedBox73,
          MainBackground(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: MainBody(height: height),
            ),
          ),
        ],
      ),
    );
  }
}
