import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileLogout extends StatelessWidget {
  const ProfileLogout({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
      txt: "Log Out",
      icon: Icons.logout_outlined,
      onTap: () => _showLogoutDialog(context), // Fixed: Correct function reference
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Logout'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                 GoRouter.of(context).go(AppRouter.kSignInView);
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }
}
