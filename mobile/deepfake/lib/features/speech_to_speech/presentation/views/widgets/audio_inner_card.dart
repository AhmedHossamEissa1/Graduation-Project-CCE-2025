import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/app_images.dart';

class AudioInnerCard extends StatelessWidget {
  const AudioInnerCard({
    super.key,
    this.voiceModel,
    this.isNewPushed,
  });
  final VoiceModel? voiceModel;
  final bool? isNewPushed;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: !isNewPushed!,
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).push(
            AppRouter.kResultView,
            extra: ResultViewArgs(
              voiceModel: voiceModel!,
              isNewPushed: true,
            ),
          );
          customScaffold(
            context,
            message: S.of(context).return_back,
            contentType: ContentType.help,
          );
          const SizedBox(height: 30);
        },
        child: Card(
          elevation: 0,
          color: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Colors.white),
          ),
          child: Row(
            children: [
              SvgPicture.asset(Assets.assetsImagesSpeechPlayAudio),
              Text(
                S.of(context).PlayOriginalAudio,
                style: Styles.textStyle12,
              ),
              const SizedBox(
                width: 8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
