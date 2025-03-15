import 'dart:developer';
import 'package:file_picker/file_picker.dart';

bool _isPicking = false; // Global flag to prevent multiple calls

Future<FilePickerResult?> audioPicker() async {
  if (_isPicking) {
    log("File picker is already active, please wait.");
    return null;
  }

  _isPicking = true; // Mark picker as active
  log("Click on upload");

  try {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );
    return result;
  } catch (e) {
    log("Error picking file: $e");
    return null;
  } finally {
    _isPicking = false; // Reset flag when picker completes
  }
}
