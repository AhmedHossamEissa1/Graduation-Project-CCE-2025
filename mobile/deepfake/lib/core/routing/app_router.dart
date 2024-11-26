
import 'package:deepfake/features/home/presentation/views/home_view.dart';
import 'package:go_router/go_router.dart';



abstract class AppRouter {
  static const kHomeView = '/homeView';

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
      
      
     
    ],
  );
}
