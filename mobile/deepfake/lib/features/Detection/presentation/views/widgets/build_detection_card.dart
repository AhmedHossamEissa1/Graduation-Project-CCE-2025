import 'dart:developer';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/Detection/Data/services/detection_service.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_states.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildDetectionCard extends StatelessWidget {
  final String? filePath;
  final Function(String result)? onResult; // Optional callback

  const BuildDetectionCard({
    super.key,
    required this.filePath,
    this.onResult,
  });

  void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadPageCubit, LoadPageStates>(
      builder: (context, loadState) {
        return CustomCard(
          cardId: "card1",
          onPressed: () {
            BlocProvider.of<UploadingCubit>(context).upload("card1");
            audioPicker();
          },
          cardModel: getCardDetectionUploadModel(context),
          customButton: loadState is Loading
              ? const CustomButton(
                  child: CircularProgressIndicator(color: Colors.black),
                )
              : CustomButton(
                  onPressed: () async {
                    if (filePath == null) {
                      customScaffold(context,
                          message: "Please upload an audio file.");
                    } else {
                      BlocProvider.of<LoadPageCubit>(context).setLoading(true);

                      try {
                        final detectionService = DetectionService(ip);
                        final prediction =
                            await detectionService.uploadAudioFile(filePath!);

                        if (prediction == "No internet connection") {
                          showErrorDialog(context,
                              "Please check your internet connection.");
                        } else if (prediction == null ||
                            prediction == "Unexpected error occurred") {
                          showErrorDialog(context,
                              "Something went wrong. Please try again.");
                        } else {
                          BlocProvider.of<DetectionCubit>(context)
                              .addAudio(filePath!, prediction);
                          onResult?.call(prediction);
                        }
                      } catch (e) {
                        log("Unexpected error: $e");
                        showErrorDialog(
                            context, "An unexpected error occurred.");
                      } finally {
                        BlocProvider.of<LoadPageCubit>(context)
                            .setLoading(false);
                      }
                    }
                  },
                  text: S.of(context).detect,
                ),
        );
      },
    );
  }
}
