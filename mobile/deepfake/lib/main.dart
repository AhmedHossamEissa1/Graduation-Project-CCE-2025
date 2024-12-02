import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:flutter/material.dart';

void main() {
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
