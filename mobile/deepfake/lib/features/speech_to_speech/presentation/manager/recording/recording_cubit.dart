import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

part 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  final AudioRecorder _recorder;
  final AudioPlayer _audioPlayer;
  String? _currentFilePath;
  StreamSubscription<PlayerState>? _playerStateSubscription;
  bool _isRecording = false;
  bool _isPlaying = false;
  final AudioRepo audioRepo;

  RecordingCubit({
    required this.audioRepo,
    AudioRecorder? recorder,
    AudioPlayer? audioPlayer,
  })  : _recorder = recorder ?? getIt.get<AudioRecorder>(),
        _audioPlayer = audioPlayer ?? getIt.get<AudioPlayer>(),
        super(RecordingInitial());

  Future<void> uploadAudioToModel(
      {required String path,
      bool withMusic = false,
      required characterId}) async {
    emit(RecordingUploadLoading());

    var resutl = await audioRepo.uploadAudio(path, withMusic, characterId);
    resutl.fold((failure) {
      emit(RecordingUploadFailure(errMessage: S.current.uploadFile));
    }, (audioPath) {
      emit(RecordingUploadSuccess(audioPath: audioPath));
    });
  }

  // Toggle recording: start if not recording, stop if recording
  Future<void> toggleRecording() async {
    if (_isRecording) {
      await stopRecording();
    } else {
      await startRecording();
    }
  }

  // Toggle playback: play if not playing, pause if playing
  Future<void> togglePlayback() async {
    if (state is RecordingPlaying) {
      // Currently playing, so pause it
      await pausePlayback();
    } else if (state is RecordingPaused) {
      // Currently paused, so resume it
      await resumeOrPlayRecording();
    } else if (state is RecordingComplete) {
      // Recording is complete, start playing from beginning
      await resumeOrPlayRecording();
    }
  }

  Future<void> startRecording() async {
    try {
      if (_isRecording) return;

      // Check permission
      if (!await _recorder.hasPermission()) {
        emit(RecordingError("Microphone permission not granted"));
        return;
      }

      // Stop any playback before recording
      await _stopAnyPlayback();

      // Create file path for the recording
      final directory = await getApplicationDocumentsDirectory();
      _currentFilePath = p.join(directory.path,
          'recording_${DateTime.now().millisecondsSinceEpoch}.wav');

      // Start recording
      await _recorder.start(const RecordConfig(), path: _currentFilePath!);
      _isRecording = true;
      emit(RecordingInProgress());
    } catch (e, stackTrace) {
      log("Recording Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Recording failed: ${e.toString()}"));
    }
  }

  Future<void> stopRecording() async {
    try {
      if (!_isRecording) return;

      await _recorder.stop();
      _isRecording = false;

      if (_currentFilePath != null && File(_currentFilePath!).existsSync()) {
        emit(RecordingComplete(_currentFilePath!));
      } else {
        emit(RecordingError("Recording file not found"));
      }
    } catch (e, stackTrace) {
      log("Stop Recording Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Stop recording failed: ${e.toString()}"));
    }
  }

  Future<void> playRecording([String? filePath]) async {
    try {
      filePath ??= _currentFilePath;
      if (filePath == null || !File(filePath).existsSync()) {
        emit(RecordingError("No valid recording available"));
        return;
      }

      await _stopAnyPlayback();
      await _audioPlayer.setFilePath(filePath);

      _playerStateSubscription = _audioPlayer.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
          emit(RecordingComplete(filePath!));
        }
      });

      await _audioPlayer.play();
      _isPlaying = true;
      emit(RecordingPlaying(filePath));
    } catch (e, stackTrace) {
      log("Playback Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Playback failed: ${e.toString()}"));
    }
  }

  Future<void> stopPlayback() async {
    try {
      if (!_isPlaying) return;

      await _audioPlayer.stop();
      _isPlaying = false;

      if (_currentFilePath != null) {
        emit(RecordingComplete(_currentFilePath!));
      } else {
        emit(RecordingInitial());
      }
    } catch (e, stackTrace) {
      log("Stop Playback Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Stop playback failed: ${e.toString()}"));
    }
  }

  Future<void> pausePlayback() async {
    try {
      if (!_isPlaying) return;

      await _audioPlayer.pause();
      _isPlaying = false;

      if (_currentFilePath != null) {
        emit(RecordingPaused(filePath: _currentFilePath!));
      }
    } catch (e, stackTrace) {
      log("Pause Playback Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Pause playback failed: ${e.toString()}"));
    }
  }

  Future<void> resumeOrPlayRecording([String? filePath]) async {
    try {
      filePath ??= _currentFilePath;
      if (filePath == null || !File(filePath).existsSync()) {
        emit(RecordingError("No valid recording available"));
        return;
      }

      // Check if we're resuming from a paused state
      if (state is RecordingPaused &&
          _audioPlayer.processingState == ProcessingState.ready) {
        // Just resume playback
        await _audioPlayer.play();
        _isPlaying = true;
        emit(RecordingPlaying(filePath));
      } else {
        // Start fresh playback
        await _stopAnyPlayback();
        await _audioPlayer.setFilePath(filePath);

        _playerStateSubscription =
            _audioPlayer.playerStateStream.listen((playerState) {
          if (playerState.processingState == ProcessingState.completed) {
            _isPlaying = false;
            emit(RecordingComplete(filePath!));
          }
        });

        await _audioPlayer.play();
        _isPlaying = true;
        emit(RecordingPlaying(filePath));
      }
    } catch (e, stackTrace) {
      log("Resume/Play Recording Error", error: e, stackTrace: stackTrace);
      emit(RecordingError("Resume/Play recording failed: ${e.toString()}"));
    }
  }

  Future<void> _stopAnyPlayback() async {
    if (_audioPlayer.playing) {
      await _audioPlayer.stop();
      _isPlaying = false;
    }
    await _playerStateSubscription?.cancel();
    _playerStateSubscription = null;
  }

  // Get current recording/playback status for UI
  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;

  @override
  Future<void> close() async {
    await _stopAnyPlayback();
    await _playerStateSubscription?.cancel();
    if (_isRecording) {
      await _recorder.stop();
    }
    super.close();
  }
}
