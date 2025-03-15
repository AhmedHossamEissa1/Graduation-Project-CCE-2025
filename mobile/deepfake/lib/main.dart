import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/services/user_model.dart';

import 'package:deepfake/core/utils/cubits/dark_cubit/dark_cubit.dart';
import 'package:deepfake/core/utils/cubits/dark_cubit/dark_stataes.dart';
import 'package:deepfake/core/utils/cubits/language_cubit/language_cubit.dart';
import 'package:deepfake/core/utils/cubits/language_cubit/language_states.dart';
import 'package:deepfake/core/utils/simple_bloc_observer.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  await Hive.initFlutter();
  // Hive.registerAdapter(UserModelAdapter());
  WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();
  // await Hive.openBox('authBox'); // Open a Hive box for storing auth value

  setUpServiceLocator();
  Bloc.observer = SimpleBlocObserver();
  await SharedPreferencesSingleton.init();
  runApp(const DeepFake());
}

class DeepFake extends StatelessWidget {
  const DeepFake({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LanguageCubit(),
        ),
        BlocProvider(
          create: (context) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeModeStates>(
        builder: (context, themeState) {
          // Ensure themeState is properly mapped to ThemeMode
          final ThemeData themee =
              (themeState is DarktMode) ? ThemeData.dark() : ThemeData.light();

          return BlocBuilder<LanguageCubit, LanguageStates>(
            builder: (context, langState) {
              final Locale locale = (langState is EnglishStates)
                  ? const Locale('en')
                  : const Locale('ar');

              return GradientBackground(
                child: MaterialApp.router(
                  locale: locale,
                  localizationsDelegates: const [
                    S.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: S.delegate.supportedLocales,
                  debugShowCheckedModeBanner: false,
                  routerConfig: AppRouter.router,
                  title: 'DeepFake App',
                  theme: themee,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
