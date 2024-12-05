import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_controls.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class UploadCards extends StatelessWidget {
  const UploadCards({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        kSizedBox16,
        const CustomDropdownMenu(),
        kSizedBox16,
        CustomCard(
          cardId: "card2",
          onPressed: () {
            BlocProvider.of<UploadingCubit>(context).upload("card2");
            audioPicker();
          },
          cardModel: kCardSpeechUploadModel,
          customButton: CustomButton(
            onPressed: () {
              //write function here
              //check if file uploaded
              //then go to next page
              GoRouter.of(context).push(AppRouter.kResultView);
            },
            text: "Convert",
          ),
        ),
        const SizedBox(height: 24),
        CustomCard(
          cardId: "card3",
          onPressed: () {},
          cardModel: kCardUploadRecordModel,
          customButton: CustomButton(
              onPressed: () {
                //write function here
              },
              text: "Convert"),
        ),
        const SizedBox(height: 48),
        const CustomControls(),
        const SizedBox(height: 48),
      ],
    );
  }
}
