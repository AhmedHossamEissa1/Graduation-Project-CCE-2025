import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo_imple.dart';
import 'package:deepfake/core/services/check_auth_service.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/services/firebase_auth_service.dart';
import 'package:deepfake/core/services/postgerl_service.dart';
import 'package:deepfake/core/services/sign_in_service.dart';
import 'package:deepfake/core/services/sign_up_service.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/core/utils/helper/audio_service.dart';
import 'package:deepfake/features/signIn_signUp/data/repos/social_auth_repo_impl.dart';
import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/speech_to_speech/data/repos/audio_repo_impl.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

final GetIt getIt = GetIt.instance;

Future<void> setUpServiceLocator() async {
  // Basic services
  getIt.registerSingleton<AudioPlayer>(AudioPlayer());
  getIt.registerSingleton<AudioService>(AudioService());
  getIt.registerSingleton<AudioRecorder>(AudioRecorder());
  getIt.registerSingleton<DatabaseService>(PostgerlService());

  getIt.registerSingleton<AudioRepo>(AudioRepoImpl(
    databaseService: getIt<DatabaseService>(),
  ));

  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());

  getIt.registerSingleton<SocialAuthRepo>(SocialAuthRepoImpl(
    firebaseAuthService: getIt<FirebaseAuthService>(),
  ));

  // ✅ Setup cookie jar and Dio with proper cookie management
  final dir = await getApplicationDocumentsDirectory();
  final fileStorage = FileStorage(dir.path);

  // Create a single cookie jar instance
  final cookieJar = PersistCookieJar(storage: fileStorage);

  // Create Dio instance with cookie management
  final dio = Dio(BaseOptions(
    baseUrl: BackEndEndpoints.baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  // Add cookie manager to Dio
  dio.interceptors.add(CookieManager(cookieJar));

  // Register both as singletons for consistent cookie sharing
  getIt.registerSingleton<PersistCookieJar>(cookieJar);
  getIt.registerSingleton<Dio>(dio);

  // ✅ Also register FileStorage for services that need it directly
  getIt.registerSingleton<FileStorage>(fileStorage);

  // Register services that depend on Dio/cookies AFTER Dio is registered
  getIt.registerSingleton<SignInService>(SignInService());
  getIt.registerSingleton<SignUpService>(SignUpService());
  getIt.registerSingleton<CheckAuthService>(CheckAuthService());

  getIt.registerSingleton<AuthRepo>(AuthRepoImple(
    checkAuthService: getIt<CheckAuthService>(),
  ));

  // ✅ Secure storage
  getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device),
  ));
}
