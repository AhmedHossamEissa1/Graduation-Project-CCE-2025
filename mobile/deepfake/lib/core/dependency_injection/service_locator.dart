import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo_imple.dart';
import 'package:deepfake/core/services/check_auth_service.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/services/postgerl_service.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:deepfake/features/speech_to_speech/data/repos/audio_repo_impl.dart';
import 'package:dio/dio.dart';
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
  getIt.registerSingleton<DatabaseService>(PostgerlService());

  getIt.registerSingleton<AudioRepo>(AudioRepoImpl(
    databaseService: getIt.get<DatabaseService>(),
  ));
  getIt.registerSingleton<Dio>(Dio());

  getIt.registerSingleton<CheckAuthService>(CheckAuthService());
   getIt.registerSingleton<AuthRepo>(AuthRepoImple(
    checkAuthService: getIt.get<CheckAuthService>(),
  ));
}
