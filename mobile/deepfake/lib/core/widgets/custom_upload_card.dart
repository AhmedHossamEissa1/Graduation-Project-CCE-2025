import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomUploadCard extends StatelessWidget {
  const CustomUploadCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 330,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                  colors: [Color(0xff502075), Color(0xff783262)])),
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              SvgPicture.asset(
                Assets.assetsImagesDetectionUpload,
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "From Audio File",
                style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style.",
                  style:
                      Styles.textStyle14.copyWith(fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(
                height: 60,
              ),
              Container(
                child: Center(
                  child: Text(
                    "Detect",
                    style: Styles.textStyle16.copyWith(
                        fontWeight: FontWeight.w700, color: Color(0xff502075)),
                  ),
                ),
                height: 50,
                width: 280,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: kAbledColor),
              )
            ],
          ),
        ),
      ],
    );
  }
}
