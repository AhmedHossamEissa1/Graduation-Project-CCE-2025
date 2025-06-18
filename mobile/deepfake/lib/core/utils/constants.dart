//colors
//padding

import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/models/custom_card_model.dart';
import 'package:flutter/material.dart';

//padding and sizedbox
const kSizedBox73 = SizedBox(
  height: 73,
);
const kSizedBox16 = SizedBox(
  height: 16,
);

const kEmail = "a@gmail.com";
const kPassword = "123456789@";
const kIsArabicLanguage = "isArabic";
const kisDarkmode = "isDarkmode";
const kisOnBoardingView = "isOnBoardingView";
//colors
const kPadding16 = EdgeInsets.all(16);
const kPrimaryColor = Color(0xffF8F8F8);
const kBlackColor = Colors.black;
const kGreenColor = Color(0xff3AC968);
const kRedColor = Color(0xffFF4433);
const kDisabledColor = Color(0xffA8A8A8);
const kAbledColor = Color(0xffF8F8F8);
const kTextSoundColor = Color(0xff464646);
const kedgesRegestration = Color(0xff0F1D45);
const kWarningColor = Color(0x00ff9966);

//gradients
const kGradientCardLightMode = LinearGradient(
  colors: [
    Color(0xff502075),
    Color(0xff783262),
  ],
);

const kGradientCardDarkMode = LinearGradient(
  colors: [
    Color(0xFF000000), // Adjusted for dark mode
    Color(0xFF1A1A1A),
    Color(0xFF333333),
    Color(0xFF4D4D4D),
    Color(0xFF666666),
  ],
  begin: Alignment(-3.6, 0),
  end: Alignment.topRight,
);

const kGradientButton = LinearGradient(
  colors: [
    Color(0xff070F40),
    Color(0xff111F46),
    Color(0xff351444),
    Color(0xff5C1C55),
    Color(0xff7C2066),
  ],
);

//card models
final CustomCardModel kCardDetectionUploadModel = CustomCardModel(
  icon: Assets.assetsImagesDetectionUpload,
  description:
      "Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style.",
  title: "From Audio File",
);

final CustomCardModel kCardSpeechUploadModel = CustomCardModel(
  icon: Assets.assetsImagesDetectionUpload,
  description:
      "Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style.",
  title: "From Audio File",
);

final CustomCardModel kCardUploadRecordModel = CustomCardModel(
  icon: Assets.assetsImagesSpeeachToSpeeachRecord,
  description:
      "Record yourself directly from your browser. The AI voice you select will imitate your speaking style, including cadence, vocal range, speed, and intonation.",
  title: "From live audio recording",
);
const kSpeechToSpeechMode = "speech-to-speech";
const kSpeechtoMusic = "speech-to-music";
const kUserDataKey = 'user_data';
const kUserEmailKey = 'user_email';
const kUserIdKey = 'user_id';
const kUserFirstNameKey = 'user_first_name';
