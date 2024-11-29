import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent, // Transparent AppBar
      elevation: 0, // Remove shadow
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              PopupMenuButton<int>(
                offset: Offset(12, 45),
                icon: Icon(
                  Icons.menu,
                  color: Colors.white,
                ),
                color: Colors.white, // Dropdown background color
                onSelected: (value) {
                  // Handle menu item actions based on `value`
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
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 0,
                    child: ListTile(
                      leading: Icon(Icons.music_note, color: Colors.black),
                      title: Text('Detect Audio'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 1,
                    child: ListTile(
                      leading:
                          Icon(Icons.record_voice_over, color: Colors.black),
                      title: Text('Speech to Speech'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 2,
                    child: ListTile(
                      leading: Icon(Icons.videogame_asset, color: Colors.black),
                      title: Text('Interactive Games'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 3,
                    child: ListTile(
                      leading: Icon(Icons.info, color: Colors.black),
                      title: Text('About'),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              GradientText(
                style: Styles.textStyle19,
                text: 'AUDIO DEEP FAKE',
                gradient: const LinearGradient(colors: [
                  Color(0XFF36CCBB),
                  Color(0XFF8865F8),
                ]),
              ),
            ],
          ),
          const Row(
            children: [
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(
                  Icons.account_circle,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 5),
                child: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
