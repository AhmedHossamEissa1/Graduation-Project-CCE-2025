import 'package:deepfake/features/Detection/presentation/views/detection_view.dart';
import 'package:deepfake/features/games/presentation/views/game_view.dart';
import 'package:deepfake/features/home/presentation/views/home_view.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/speech_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kSpeechView = '/speechView';
  static const kDetectionView = '/detectionView';
  static const kGame = '/gameView';

  static final router = GoRouter(
    initialLocation: kHomeView, // default start
    routes: [
      // GoRoute( //to add new Route (screen)
      //   path: '/',
      //   builder: (context, state) => const SplashView(),  // defaulf for splash screen
      // ),

      GoRoute(
        path: kHomeView,
        builder: (context, state) => const HomeView(),
      ),

      GoRoute(
        path: kDetectionView,
        builder: (context, state) => const DetectionView(),
      ),

      GoRoute(
        path: kSpeechView,
        builder: (context, state) => const SpeechView(),
      ),

      GoRoute(
        path: kGame,
        builder: (context, state) => const GameView(),
      ),
    ],
  );
}
