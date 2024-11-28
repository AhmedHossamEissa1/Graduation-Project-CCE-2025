import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_upload_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetectionViewBody extends StatelessWidget {
  const DetectionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 100, left: 10, right: 10),
      child: Container(
        decoration: BoxDecoration(
            color: Color(0xff18183A).withOpacity(0.3),
            borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding:
              const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 300),
          child: SizedBox(child: CustomUploadCard()),
        ),
      ),
    );
  }
}
