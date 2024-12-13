import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/simple_bloc_observer.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
        locale: const Locale('ar'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        title: 'kHomeView',
      ),
    );
  }
}
