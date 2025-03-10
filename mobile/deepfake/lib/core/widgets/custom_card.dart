import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/models/custom_card_model.dart';
import 'package:deepfake/core/widgets/custom_bloc_consumer_uploading.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard(
      {super.key,
      required this.cardModel,
      this.isButton = false,
      this.customButton,
      required this.onPressed,
      required this.cardId,
      this.secondCustomButton});

  final CustomCardModel cardModel;
  final bool isButton;
  final CustomButton? customButton;
  final CustomButton? secondCustomButton;
  final void Function() onPressed;
  final String cardId;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient:
                isDarkMode ? kGradientCardDarkMode : kGradientCardLightMode,
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 12,
              ),
              // contentWidget,
              CustomBlocConsumerUploading(
                cardId: cardId,
                cardModel: cardModel,
                onPressed: onPressed,
              ),

              customButton ?? const SizedBox(),
              const SizedBox(
                height: 24,
              ),
              secondCustomButton ?? const SizedBox(),
              const SizedBox(
                height: 12,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
