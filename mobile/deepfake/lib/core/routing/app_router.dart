import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/features/Detection/presentation/views/detection_view.dart';
import 'package:deepfake/features/about/presentation/views/about_view.dart';
import 'package:deepfake/features/games/presentation/views/game_view.dart';
import 'package:deepfake/features/games/presentation/views/widgets/game_view_body.dart';
import 'package:deepfake/features/home/presentation/views/home_view.dart';
import 'package:deepfake/features/onBoarding/presentation/views/onBoarding_view.dart';
import 'package:deepfake/features/profile/presentation/views/profile_view.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/signIn_view.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/signUp_view.dart';
import 'package:deepfake/features/speech_to_speech/data/models/result_audio_arg.dart';
import 'package:deepfake/features/speech_to_speech/domain/audio_repo.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/record_view.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/result_view.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/speech_view.dart';
import 'package:deepfake/features/speech_to_text/presentation/view/speech_to_text_view.dart';
import 'package:deepfake/features/splash/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/text_to_speech/presentation/views/text_to_speech_view.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kSpeechView = '/speechView';
  static const kDetectionView = '/detectionView';
  static const kGameView = '/gameView';
  static const kGameViewBody = '/gameViewBody';
  static const kAboutView = '/aboutView';
  static const kOnBoardingView = '/onBoardingView';
  static const kSignInView = '/signInView';
  static const kSignUpView = '/signUpView';
  static const kResultView = '/resultView';
  static const kProfileView = '/profileView';
  static const kRecordView = '/recordView';
  static const kTextToSpeech = '/textToSpeech';
  static const kSplashView = '/splashView';
  static const kSpeechToTextView = '/speechToTextView';

  static final router = GoRouter(
    initialLocation: kHomeView, // default start
    routes: [
      GoRoute(
        //to add new Route (screen)
        path: kSplashView,
        builder: (context, state) =>
            const SplashView(), // default for splash screen
      ),
      GoRoute(
        path: kHomeView,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: kDetectionView,
        builder: (context, state) => BlocProvider(
          create: (context) => UploadingCubit(getIt.get<AudioRepo>()),
          child: const DetectionView(),
        ),
      ),
      GoRoute(
        path: kSpeechView,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => UploadingCubit(getIt.get<AudioRepo>()),
            child: const SpeechView(),
          );
        },
      ),
      GoRoute(
        path: kRecordView,
        builder: (context, state) => BlocProvider(
          create: (context) => RecordingCubit(
            audioRepo: getIt.get<AudioRepo>()
          ),
          child: const RecordView(),
        ),
      ),
      GoRoute(
        path: kResultView,
        builder: (context, state) {
          final args = state.extra as ResultViewArgs;
          return ResultView(
            voiceModel: args.voiceModel,
            isNewPushed: args.isNewPushed,
          );
        },
      ),
      GoRoute(
        path: kGameView,
        builder: (context, state) => const GameView(),
      ),
      GoRoute(
        path: kTextToSpeech,
        builder: (context, state) => const TextToSpeechView(),
      ),
      GoRoute(
        // path: kGameViewBody,
        // path: AppRouter.kGameViewBody,
        path: kGameViewBody,
        builder: (context, state) => GameViewBody(),
      ),
      GoRoute(
        path: kAboutView,
        builder: (context, state) => const AboutView(),
      ),
      GoRoute(
        path: kOnBoardingView,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: kSignInView,
        builder: (context, state) => const SignInView(),
      ),
      GoRoute(
        path: kSignUpView,
        builder: (context, state) => const SignupView(),
      ),
      GoRoute(
        path: kProfileView,
        builder: (context, state) => const ProfileView(),
      ),

       GoRoute(
        path: kSpeechToTextView,
        builder: (context, state) =>
             SpeechToTextView(), // default for splash screen
      ),
    ],
  );
}
