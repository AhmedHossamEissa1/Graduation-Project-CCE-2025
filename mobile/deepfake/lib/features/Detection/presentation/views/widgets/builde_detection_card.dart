import 'dart:developer';

import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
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
  const BuildDetectionCard({super.key, required this.filePath});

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
                    if (filePath != null) {
                      BlocProvider.of<LoadPageCubit>(context).setLoading(true);

                      try {
                        final detectionService = DetectionService(ip);
                        final prediction =
                            await detectionService.uploadAudioFile(filePath!);

                        if (prediction != null) {
                          BlocProvider.of<DetectionCubit>(context)
                              .addAudio(filePath!, prediction);
                        } else {
                          log("Prediction is null");
                        }
                      } catch (e) {
                        log("Upload error: $e");
                      }

                      BlocProvider.of<LoadPageCubit>(context)
                          .setLoading(false);
                    }
                  },
                  text: S.of(context).detect,
                ),
        );
      },
    );
  }
}
