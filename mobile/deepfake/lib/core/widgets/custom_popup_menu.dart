import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomPopupMenu extends StatelessWidget {
  const CustomPopupMenu({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return PopupMenuButton<int>(
      offset: const Offset(12, 45),
      icon: const Icon(
        Icons.menu,
        color: Colors.white,
      ),
      color: Colors.white, // Dropdown background color
      onSelected: (value) {
        // Handle menu item actions based on `value`
        selectPage(value, context);
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 0,
          child: ListTile(
            leading: const Icon(Icons.music_note, color: Colors.black),
            title: Text(
              S.of(context).DetectionHomeCardTitle,
              style: Styles.textStyle12.copyWith(
                color: isDarkMode ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
        PopupMenuItem(
          value: 1,
          child: ListTile(
            leading: const Icon(Icons.record_voice_over, color: Colors.black),
            title: Text(S.of(context).SpeechToSpeechHomeCardTitle),
          ),
        ),
        PopupMenuItem(
          value: 2,
          child: ListTile(
            leading: const Icon(Icons.menu_book, color: Colors.black),
            title: Text(S.of(context).CardSpeechTitle),
          ),
        ),
        PopupMenuItem(
          value: 3,
          child: ListTile(
            leading: const Icon(Icons.videogame_asset, color: Colors.black),
            title: Text(S.of(context).GameHomeCardTitle),
          ),
        ),
        PopupMenuItem(
          value: 4,
          child: ListTile(
            leading: const Icon(Icons.info, color: Colors.black),
            title: Text(S.of(context).about),
          ),
        ),
      ],
    );
  }
}

void selectPage(int value, BuildContext context) {
  final String? currentRoute = GoRouterState.of(context).path;
  final bool isHome = currentRoute == AppRouter.kHomeView;
  log(currentRoute.toString());

  switch (value) {
    case 0:
      if (isHome) {
        GoRouter.of(context).push(AppRouter.kDetectionView);
      } else {
        GoRouter.of(context).pushReplacement(AppRouter.kDetectionView);
      }
      break;
    case 1:
      if (isHome) {
        GoRouter.of(context).push(AppRouter.kSpeechView);
      } else {
        GoRouter.of(context).pushReplacement(AppRouter.kSpeechView);
      }
      break;
    case 2:
      if (isHome) {
        GoRouter.of(context).push(AppRouter.kTextToSpeech);
      } else {
        GoRouter.of(context).push(AppRouter.kTextToSpeech);
      }
      break;
    case 3:
      if (isHome) {
        GoRouter.of(context).push(AppRouter.kGameView);
      } else {
        GoRouter.of(context).pushReplacement(AppRouter.kGameView);
      }
      break;
    case 4:
      if (isHome) {
        GoRouter.of(context).push(AppRouter.kAboutView);
      } else {
        GoRouter.of(context).pushReplacement(AppRouter.kAboutView);
      }
      break;
  }
}
