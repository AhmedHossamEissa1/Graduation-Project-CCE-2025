import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

part 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  final _recorder = getIt.get<AudioRecorder>();
  final audioPlayer = getIt.get<AudioPlayer>();
  String? _currentFilePath;

  RecordingCubit() : super(RecordingInitial());

  Future<void> startRecording() async {
    log("currentFilePath in startRecording: $_currentFilePath");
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
      if (await _recorder.isRecording()) {
        await _recorder.stop();
      }
      emit(RecordingComplete(_currentFilePath!));
    } catch (e) {
      emit(RecordingError("Error stopping recording: ${e.toString()}"));
    }
  }

Future<void> playRecording(String? filePath) async {
    try {
      filePath ??= _currentFilePath;
      log("filePath in playing: $filePath");

      if (filePath == null || !File(filePath).existsSync()) {
        if (!isClosed) {
          emit(RecordingError("No valid recording available to play"));
        }
        return;
      }

      // Stop any ongoing playback before setting a new file
      if (audioPlayer.playing) {
        await audioPlayer.stop();
      }

      // Set the file path and play
      await audioPlayer.setFilePath(filePath);
      await audioPlayer.play();
      log("after play");

      if (!isClosed) {
        emit(RecordingPlaying(filePath));
      }

      // Listen to player state changes
      audioPlayer.playerStateStream.listen((playerState) {
        if (playerState.processingState == ProcessingState.completed) {
          if (!isClosed) {
            emit(RecordingComplete(filePath!));
          }
          audioPlayer.stop(); // Stop the player after completion
        }
      });
    } catch (e) {
      if (!isClosed) {
        emit(RecordingError("Failed to play recording: ${e.toString()}"));
      }
    }
  }


  Future<void> pauseRecording() async {
    try {
      await audioPlayer.pause();
      if (!isClosed) {
        emit(RecordingPaused(filePath: _currentFilePath!));
      }
    } catch (e) {
      if (!isClosed) {
        emit(RecordingError("Failed to pause recording: ${e.toString()}"));
      }
    }
  }

  Future<void> stopPlayback() async {
    try {
      if (audioPlayer.playing) {
        await audioPlayer.stop();
      }
      emit(RecordingComplete(_currentFilePath!));
    } catch (e) {
      emit(RecordingError("Error stopping playback: ${e.toString()}"));
    }
  }

  // Cleanup method to release resources
  @override
  Future<void> close() {
    return super.close();
  }
}
