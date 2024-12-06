import 'dart:developer';

import 'package:deepfake/core/utils/helper/open_file.dart';
import 'package:file_picker/file_picker.dart';

void audioPicker() async{
                  log("click on upload");
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      //select allowed file type (audio only)
      // allowedExtensions: ['wav', 'mp3', 'ogg'],
      type: FileType.audio,
    );

    if (result == null) {
      log("no file selected");
      return;
    }
    final file = result.files.first;
    openFile(file);
    log(file.name);
 }

