import 'dart:developer';

import 'package:file_picker/file_picker.dart';

Future<FilePickerResult?> audioPicker() async {
  log("click on upload");
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.audio,
  );

  return result;
  // openFile(file);
  // log(file.name);
}
