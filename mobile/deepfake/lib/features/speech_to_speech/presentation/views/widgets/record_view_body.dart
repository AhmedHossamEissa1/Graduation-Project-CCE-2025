import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_form.dart';
import 'package:flutter/material.dart';

class RecordViewBody extends StatefulWidget {
  const RecordViewBody({super.key});

  @override
  State<RecordViewBody> createState() => _RecordViewBodyState();
}

class _RecordViewBodyState extends State<RecordViewBody> {
  String characterId = "1"; // Default character ID

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                  padding: const EdgeInsets.only(left: 16),
                  child: CustomDropdownMenu(
                    onchanged: (value) {
                      characterId = value;
                      setState(() {
                        characterId = value;
                      });
                    },
                  ),
                ),
                kSizedBox16,
                RecordForm(
                  characterId: characterId ,
                ),
                kSizedBox73,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
