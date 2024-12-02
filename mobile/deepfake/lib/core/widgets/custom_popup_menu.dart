import 'package:deepfake/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomPopupMenu extends StatelessWidget {
  const CustomPopupMenu({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
        const PopupMenuItem(
          value: 0,
          child: ListTile(
            leading: Icon(Icons.music_note, color: Colors.black),
            title: Text('Detect Audio'),
          ),
        ),
        const PopupMenuItem(
          value: 1,
          child: ListTile(
            leading: Icon(Icons.record_voice_over, color: Colors.black),
            title: Text('Speech to Speech'),
          ),
        ),
        const PopupMenuItem(
          value: 2,
          child: ListTile(
            leading: Icon(Icons.videogame_asset, color: Colors.black),
            title: Text('Interactive Games'),
          ),
        ),
        const PopupMenuItem(
          value: 3,
          child: ListTile(
            leading: Icon(Icons.info, color: Colors.black),
            title: Text('About'),
          ),
        ),
      ],
    );
  }
}




void selectPage(int value, BuildContext context) {
  switch (value) {
    case 0:
      GoRouter.of(context).push(AppRouter.kDetectionView);
      break;
    case 1:
      GoRouter.of(context).push(AppRouter.kSpeechView);
      break;
    case 2:
      GoRouter.of(context).push(AppRouter.kGameView);
      break;
    case 3:
      GoRouter.of(context).push(AppRouter.kAboutView);
      break;
  }
}
