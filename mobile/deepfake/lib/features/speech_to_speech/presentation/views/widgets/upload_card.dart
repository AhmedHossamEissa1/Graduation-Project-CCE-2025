import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/utils/helper/build_success_snackbar.dart';
import 'package:deepfake/core/utils/helper/convert_audio_file.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class UploadCards extends StatelessWidget {
  const UploadCards({super.key, required this.characterId});

  final String characterId;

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
                    log("card id 2");
                    BlocProvider.of<UploadingCubit>(context).upload("card2");
                  },
                  cardModel: getCardSpeechUploadModel(context),
                  customButton: CustomButton(
                    onPressed: () async {
                      // log("without music");
                      // log("characterId when I press convert: $characterId");
                      buildSucessSnackBar(context, S.of(context).wait,color: kWarningColor);
                      await convertAudiofile(state, context,
                          characterId: characterId); // ! handle without music
                    },
                    text: S.of(context).Convert,
                  ),
                  secondCustomButton: CustomButton(
                    text: S
                        .of(context)
                        .convert_with_music, //! handle convert in the cubit (with music)
                    onPressed: () async {
                      log("with music");
                    buildSucessSnackBar(context, S.of(context).wait,
                          color: kWarningColor);
                      await convertAudiofile(state, context, withMusic: true);
                    },
                  ),
                ),
                kSizedBox16,
                CustomCard(
                  cardId: "card3",
                  onPressed: () {
                    GoRouter.of(context).pushReplacement(AppRouter.kRecordView);
                  },
                  cardModel: getCardRecordUploadModel(context),
                  customButton: CustomButton(
                    onPressed: () {
                      GoRouter.of(context).push(
                        AppRouter.kRecordView,
                      );
                    },
                    text: S.of(context).Record,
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
