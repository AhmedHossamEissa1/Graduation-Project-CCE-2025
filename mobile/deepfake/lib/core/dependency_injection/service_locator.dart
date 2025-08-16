import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo_imple.dart';
import 'package:deepfake/core/services/check_auth_service.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/services/firebase_auth_service.dart';
import 'package:deepfake/core/services/postgerl_service.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/signIn_signUp/data/repos/social_auth_repo_impl.dart';
import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/speech_to_speech/data/repos/audio_repo_impl.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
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
  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());

  getIt.registerSingleton<SocialAuthRepo>(SocialAuthRepoImpl(
      firebaseAuthService: getIt.get<FirebaseAuthService>()));

  getIt.registerSingleton<AuthRepo>(AuthRepoImple(
    checkAuthService: getIt.get<CheckAuthService>(),
  ));

  getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device),
  ));
}

Future<void> setupDependencies() async {
  // final dir = await getApplicationDocumentsDirectory();
  // final storage = FileStorage(dir.path);

  // Register as a factory that accepts a FileStorage parameter.
  getIt.registerFactoryParam<PersistCookieJar, FileStorage, void>(
    (storage, _) => PersistCookieJar(storage: storage),
  );
}
