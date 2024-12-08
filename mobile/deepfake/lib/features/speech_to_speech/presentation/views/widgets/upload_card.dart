import 'dart:developer';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class UploadCards extends StatelessWidget {
  const UploadCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        kSizedBox16,
        BlocBuilder<UploadingCubit, UploadingState>(
          builder: (context, state) {
            return Column(
              children: [
                CustomCard(
                  cardId: "card2",
                  onPressed: () {
                    BlocProvider.of<UploadingCubit>(context).upload("card2");
                  },
                  cardModel: kCardSpeechUploadModel,
                  customButton: CustomButton(
                    onPressed: () {
                      if (state is UploadingSuccess) {
                        // Ensure the file is uploaded
                        final filePath = state.filePath;
                        // Navigate to Result View with the file path
                        GoRouter.of(context).push(
                          AppRouter.kResultView,
                          extra: filePath,
                        );

                        BlocProvider.of<UploadingCubit>(context)
                            .goToConvert("card2");
                      } else if (state is UploadingError) {
                        // Show error message
                        customScaffold(context,
                            message:
                                "Error Uploading Audio, ${state.error}, pleas try agian",
                            contentType: ContentType.failure);
                      } else {
                        log("failer");
                        customScaffold(context, message: "Upload Audio First");
                      }
                    },
                    text: "Convert",
                  ),
                ),
                kSizedBox16,
                CustomCard(
                  cardId: "card3",
                  onPressed: () {
                    GoRouter.of(context).push(AppRouter.kRecordView);
                  },
                  cardModel: kCardUploadRecordModel,
                  customButton: CustomButton(
                    onPressed: () {
                      // Placeholder function for additional logic
                    },
                    text: "Convert",
                  ),
                )
              ],
            );
          },
        ),
        const SizedBox(height: 48),
      ],
    );
  }
}
