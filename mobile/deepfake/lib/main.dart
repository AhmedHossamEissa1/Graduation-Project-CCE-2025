import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/simple_bloc_observer.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpServiceLocator();
  Bloc.observer = SimpleBlocObserver();
  runApp(const DeepFake());
}

class DeepFake extends StatelessWidget {
  const DeepFake({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        title: 'kHomeView',
      ),
    );
  }
}
