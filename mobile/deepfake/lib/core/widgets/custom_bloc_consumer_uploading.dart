import 'dart:developer';

import 'package:deepfake/core/utils/models/custom_card_model.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBlocConsumerUploading extends StatelessWidget {
  const CustomBlocConsumerUploading({
    super.key,
    required this.cardId,
    required this.cardModel,
    required this.onPressed,
  });

  final String cardId;
  final CustomCardModel cardModel; // Replace with the actual type of cardModel
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    Widget contentWidget = IconButton(
      onPressed: onPressed,
      icon: SvgPicture.asset(cardModel.icon),
    );

    return BlocBuilder<UploadingCubit, UploadingState>(
      builder: (context, state) {
        if (state.cardId == cardId) {
          if (state is GoToConvert) {
            log("GoToConvert state for cardId: $cardId");
            if (cardId == "card2") {
              log("change card title");
              cardModel.title = S.of(context).CardSpeechTitle;
            }
          }
          if (state is UploadingLoading) {
            cardModel.title = S.of(context).Uploading;
            contentWidget = const CircularProgressIndicator(
              color: Colors.white,
            );
          } else if (state is UploadingSuccess) {
            cardModel.title = S.of(context).UploadingSuccess;
            contentWidget = IconButton(
              onPressed: onPressed,
              icon: SvgPicture.asset(cardModel.icon),
            );
          } else if (state is UploadingError) {
            cardModel.title = S.of(context).CardSpeechTitle;
            contentWidget = IconButton(
              onPressed: onPressed,
              icon: SvgPicture.asset(cardModel.icon),
            );
          }
        }
        return Column(
          children: [
            contentWidget,
            Text(cardModel.title, style: Styles.textStyle16),
            const SizedBox(
              height: 12,
            ),
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                cardModel.description,
                style: Styles.textStyle12,
              ),
            ),
            const SizedBox(
              height: 48,
            ),
          ],
        );
      },
    );
  }
}
