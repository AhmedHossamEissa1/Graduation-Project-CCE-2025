import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:path/path.dart' as p;

part 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  // final Record _audioRecorder = Record();
  final _recorder = AudioRecorder();
  RecordingCubit() : super(RecordingInitial());

  Future<void> startRecording() async {
    if (await _recorder.hasPermission()) {
      final Directory directory = await getApplicationDocumentsDirectory();
      final String filePath = p.join(directory.path, 'recorder.wav');
      await _recorder.start(const RecordConfig(), path: filePath);
    }
    emit(RecordingInProgress());
  }
  Future<void> stopRecording() async {
    final String? filePath = await _recorder.stop();
    // await _recorder.stop();
    if (filePath != null) {
  emit(RecordingComplete(
    filePath
  ));
  }
  else{
    emit(RecordingError("Failed to stop recording"));
  }
}



  }

