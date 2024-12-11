import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:path/path.dart' as p;

part 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  final _recorder = getIt.get<AudioRecorder>();
  final _audioPlayer = getIt.get<AudioPlayer>();
  String? _currentFilePath;

  RecordingCubit() : super(RecordingInitial());

  Future<void> startRecording() async {
    try {
      if (await _recorder.hasPermission()) {
        final Directory directory = await getApplicationDocumentsDirectory();
        final String filePath = p.join(directory.path, 'recorder.wav');
        await _recorder.start(const RecordConfig(), path: filePath);
        _currentFilePath = filePath;
        emit(RecordingInProgress());
      } else {
        emit(RecordingError("Microphone permission not granted"));
      }
    } catch (e) {
      emit(RecordingError("Failed to start recording: ${e.toString()}"));
    }
  }

  Future<void> stopRecording() async {
    try {
      final String? filePath = await _recorder.stop();
      if (filePath != null) {
        log("File path: $filePath");
        _currentFilePath = filePath;
        emit(RecordingComplete(filePath));
      } else {
        emit(RecordingError("Failed to stop recording"));
      }
    } catch (e) {
      emit(RecordingError("Error stopping recording: ${e.toString()}"));
    }
  }

  Future<void> playRecording(String? filePath) async {
    try {
      filePath ??= _currentFilePath;

      if (filePath == null) {
        emit(RecordingError("No recording available to play"));
        return;
      }

      // If already playing, pause
      if (state is RecordingPlaying) {
        await _audioPlayer.pause();
        emit(RecordingPaused(filePath: filePath));
        return;
      }

      // If paused, resume playing
      if (state is RecordingPaused || state is RecordingComplete) {
        // Reset audio player to ensure it can replay from the beginning
        await _audioPlayer.stop();
        await _audioPlayer.setFilePath(filePath);

        _audioPlayer.play();
        emit(RecordingPlaying(filePath));

        // Listen for playback completion
        _audioPlayer.playerStateStream.listen((playerState) {
          if (playerState.processingState == ProcessingState.completed) {
            emit(RecordingComplete(filePath!));
          }
        });
        return;
      }
    } catch (e) {
      emit(RecordingError("Failed to play recording: ${e.toString()}"));
    }
  }

  Future<void> pauseRecording() async {
    try {
      await _audioPlayer.pause();
      emit(RecordingPaused(filePath: _currentFilePath!));
    } catch (e) {
      emit(RecordingError("Failed to pause recording: ${e.toString()}"));
    }
  }

  Future<void> stopPlayback() async {
    try {
      await _audioPlayer.stop();
      emit(RecordingComplete(_currentFilePath!));
    } catch (e) {
      emit(RecordingError("Failed to stop playback: ${e.toString()}"));
    }
  }

  // Cleanup method to release resources
  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
