import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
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
                      } else if (state is UploadingError) {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error: ${state.error}")),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please upload an audio file first!"),
                          ),
                        );
                      }
                    },
                    text: "Convert",
                  ),
                ),
                kSizedBox16,
                CustomCard(
                  cardId: "card3",
                  onPressed: () {},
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
