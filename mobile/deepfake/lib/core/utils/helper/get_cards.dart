import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/models/custom_card_model.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

// final CustomCardModel kCardSpeechUploadModel = CustomCardModel(
//   icon: Assets.assetsImagesDetectionUpload,
//   description:
//       "Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style.",
//   title: "From Audio File",
// );


CustomCardModel getCardSpeechUploadModel(BuildContext context) {
  return CustomCardModel(
    icon: Assets.assetsImagesDetectionUpload,
    description: S.of(context).CardSpeechDescription,
    title: S.of(context).CardSpeechTitle,
  );
}

CustomCardModel getCardDetectionUploadModel(BuildContext context) {
  return CustomCardModel(
    icon: Assets.assetsImagesDetectionUpload,
    description: S.of(context).CardDetectionDescription,
    title: S.of(context).CardDetectionhTitle,
  );
}

CustomCardModel getCardRecordUploadModel(BuildContext context) {
  return CustomCardModel(
    icon: Assets.assetsImagesSpeeachToSpeeachRecord,
    description: S.of(context).CardRecordDescription,
    title: S.of(context).CradRecordTitle,
  );
}
