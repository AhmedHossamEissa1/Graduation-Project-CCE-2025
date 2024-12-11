import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:record/record.dart';

final GetIt getIt = GetIt.instance;

void setUpServiceLocator() {
  getIt.registerSingleton<AudioPlayer>(
    AudioPlayer(),
  );

  getIt.registerSingleton<AudioService>(AudioService());
  getIt.registerSingleton<AudioRecorder>(AudioRecorder());
}
