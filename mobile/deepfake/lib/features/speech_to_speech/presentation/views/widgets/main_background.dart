import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_controls.dart';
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
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            kSizedBox16,
            const CustomDropdownMenu(),
            kSizedBox16,
            CustomCard(
              onPressed: () async {
                audioPicker();
              },
              cardModel: kCardUploadModel,
            ),
            const SizedBox(
              height: 24,
            ),
            CustomCard(onPressed: () {}, cardModel: kCardUploadRecordModel),
            const SizedBox(
              height: 48,
            ),
            // const AudioCard(),
            const CustomControls(),
          ],
        ),
      ),
    );
  }
}
