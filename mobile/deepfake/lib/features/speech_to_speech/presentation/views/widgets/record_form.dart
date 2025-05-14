import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_record_button.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_submit_button_recording.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_play_controls.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecordForm extends StatelessWidget {
  const RecordForm({super.key, required this.characterId});

  final String characterId;

  @override
  Widget build(BuildContext context) {
    var isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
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
                S.of(context).RecordViewTitle,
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
              //recording button
              onPressed: () {
                BlocProvider.of<RecordingCubit>(context).startRecording();
              },
            ),
            kSizedBox73,
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RecordPlayControls(),
                Column(
                  children: [],
                )
              ],
            ),
            CustomSubmitButtonRecording(
              characterId: characterId,
              text: S.of(context).convert_without_music,
              onPressed: () async {
                await BlocProvider.of<RecordingCubit>(context).stopRecording();
                //  await BlocProvider.of<RecordingCubit>(context).close();
              },
              color: isDarkMode
                  ? const Color.fromARGB(255, 35, 35, 35)
                  : const Color(0xff61335D),
            ),
            kSizedBox16,
            CustomSubmitButtonRecording(
              characterId: characterId,
              text: S.of(context).convert_with_music,
              isMusic: true,
              onPressed: () async {
                await BlocProvider.of<RecordingCubit>(context).stopRecording();
                //  await BlocProvider.of<RecordingCubit>(context).close();
              },
              color: isDarkMode
                  ? const Color.fromARGB(255, 35, 35, 35)
                  : const Color(0xff61335D),
            ),
            kSizedBox16,
            kSizedBox16,
          ],
        ),
      ),
    );
  }
}
