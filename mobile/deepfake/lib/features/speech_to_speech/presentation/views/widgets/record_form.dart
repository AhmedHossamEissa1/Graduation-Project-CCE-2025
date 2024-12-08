import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_record_button.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_button_body.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_play_controls.dart';
import 'package:flutter/material.dart';

class RecordFrom extends StatelessWidget {
  const RecordFrom({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(
                height: 24,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Live Audio Recording",
                  style: Styles.textStyle16Bold.copyWith(
                    color: const Color(0xff0F1D45),
                  ),
                ),
              ),
              const SizedBox(
                height: 13,
              ),
              const Divider(
                height: 72 * 2,
                color: kBlackColor,
                thickness: 2,
              ),
              CustomRecordButton(
                onPressed: () {},
                child: const RecordButtonBody(),
              ),
              kSizedBox73,
              kSizedBox73,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const RecordPlayControls(),
                  CustomRecordButton(
                    onPressed: () {},
                    color: const Color(0xff61335D),
                    child: Text(
                      "Submit",
                      style: Styles.textStyle16,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
