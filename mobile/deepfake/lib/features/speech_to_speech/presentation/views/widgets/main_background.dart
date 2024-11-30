import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:flutter/material.dart';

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
      child: const Padding(
        padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 16,
            ),
            CustomDropdownMenu(),
            SizedBox(
              width: 16,
            ),
            SizedBox(
              height: 16,
            ),
            CustomCard(
              cardModel: kCardUploadModel,
            ),
            SizedBox(
              height: 24,
            ),
            CustomCard(cardModel: kCardUploadRecordModel),
          ],
        ),
      ),
    );
  }
}
