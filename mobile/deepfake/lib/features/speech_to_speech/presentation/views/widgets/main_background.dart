import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_controls.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainBackground extends StatelessWidget {
  const MainBackground({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      width: MediaQuery.sizeOf(context).width * 0.93,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: const Color(0x00000000).withOpacity(0.2),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            kSizedBox16,
            const CustomDropdownMenu(),
            kSizedBox16,
            CustomCard(
              cardId: "card2",
              onPressed: () async {
                BlocProvider.of<UploadingCubit>(context).upload("card2");
                audioPicker();
              },
              cardModel: kCardSpeechUploadModel,
              customButton: const CustomButton(
                text: "Convert",
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            CustomCard(
              cardId: "card3",
              onPressed: () {
                
                // BlocProvider.of<UploadingCubit>(context).upload("card3");
              },
              cardModel: kCardUploadRecordModel,
              customButton: const CustomButton(text: "Convert"),
            ),
            const SizedBox(
              height: 48,
            ),
            // const AudioCard(),
            const CustomControls(),
          ],
        ),
      ),
    );
  }
}
