import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/models/custom_card_model.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/sound_card.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

// final CustomCardModel kCardSpeechUploadModel = CustomCardModel(
//   icon: Assets.assetsImagesDetectionUpload,
//   description:
//       "Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style.",
//   title: "From Audio File",
// );

final List<SoundCardModel> soundCards = [
  SoundCardModel(
    color: Colors.red,
    title: 'مشريبتش من نيلها طب جربت تغنيلها',
    fakeOrReal: 'Fake!',
    date: 'December 04,2023 11:27 AM',
  ),
  SoundCardModel(
    color: Colors.green,
    title: 'osidf ssdndsigisngs nsg ng  gueu  euer u eru eveu eru g nerugner',
    fakeOrReal: 'Real!',
    date: 'December 04,2023 11:27 AM',
  ),
  SoundCardModel(
    color: Colors.red,
    title: 'adasd  afbad fdf ef e fef be feft7wftew f wf b',
    fakeOrReal: 'Fake!',
    date: 'December 04,2023 11:27 AM',
  ),
  SoundCardModel(
    color: Colors.green,
    title: 'مشريبتش من نيلها طب جربت تغنيلها',
    fakeOrReal: 'Real!',
    date: 'December 04,2023 11:27 AM',
  ),
];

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

SoundCard getsoundCard(BuildContext context, String str,
    {required SoundCardModel soundCardModel}) {
  return SoundCard(
    soundCardModel: SoundCardModel(
      color: str == "Fake" ? Colors.red : Colors.green,
      title: 'مشريبتش من نيلها طب جربت تغنيلها',
      fakeOrReal: str == "Fake" ? S.of(context).fake : S.of(context).real,
      date: 'December 04,2023 11:27 AM',
    ),
  );
}
