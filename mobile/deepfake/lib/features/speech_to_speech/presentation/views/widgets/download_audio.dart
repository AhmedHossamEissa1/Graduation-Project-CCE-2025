import 'dart:developer';
import 'dart:io';

import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/speech_to_speech/data/models/audio_model.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DownloadAudio extends StatelessWidget {
  final VoiceModel voiceModel;
  const DownloadAudio({super.key, required this.voiceModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            S.of(context).Download,
            style: Styles.textStyle14.copyWith(color: const Color(0xFF1B1437)),
          ),
          IconButton(
            icon: SvgPicture.asset(Assets.assetsImagesSpeechDownload),
            onPressed: () async {
              try {
                // 1) Read the converted file from app directory
                final inputFile = File(voiceModel.newVoicePath!);
                log('Input file path: ${voiceModel.newVoicePath}');
                if (!await inputFile.exists()) {
                  throw Exception('Converted audio not found');
                }
                final bytes = await inputFile.readAsBytes();

                // 2) Determine base directory and create '/deepfake/converted'
                Directory baseDir;
                if (Platform.isAndroid) {
                  baseDir = await getExternalStorageDirectory() ??
                      await getApplicationDocumentsDirectory();
                } else {
                  baseDir = await getApplicationDocumentsDirectory();
                }
                final targetDir =
                    Directory(p.join(baseDir.path, 'deepfake', 'converted'));
                if (!await targetDir.exists()) {
                  await targetDir.create(recursive: true);
                }

                // 3) Compose output path and write the file
                final outPath =
                    p.join(targetDir.path, '${voiceModel.title}.wav');
                await File(outPath).writeAsBytes(bytes);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Saved to $outPath')),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error saving file: $e')),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
