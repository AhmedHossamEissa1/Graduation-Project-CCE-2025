import 'package:deepfake/core/utils/custom_card_model.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomCard extends StatelessWidget {
  const CustomCard(
      {super.key,
      required this.cardModel,
      this.isButton = false,
      this.customButton});

  final CustomCardModel cardModel;
  final bool isButton;
  final CustomButton? customButton;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: MediaQuery.sizeOf(context).height * 0.35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [
                Color(0xff502075),
                Color(0xff783262),
              ],
            ),
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 12,
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset(cardModel.icon),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                cardModel.title,
                style: Styles.textStyle16,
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
              isButton ? const CustomButton() : const SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}
