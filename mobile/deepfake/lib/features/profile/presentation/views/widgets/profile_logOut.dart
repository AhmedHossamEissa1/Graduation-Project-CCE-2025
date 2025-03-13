import 'package:deepfake/core/auth_cubit/auth_cubit.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileLogout extends StatelessWidget {
  const ProfileLogout({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
      txt: S.of(context).logOut,
      icon: Icons.logout_outlined,
      onTap: () =>
          _showLogoutDialog(context), // Fixed: Correct function reference
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).confirmLogout),
          content: Text(S.of(context).sureLogout),
          actions: [
            TextButton(
              onPressed: () {
                // log out
                Navigator.of(context).pop(); // Close the dialog
                GoRouter.of(context).go(AppRouter.kSignInView);
                // BoolManager().makeFalse();
              },
              child: Text(S.of(context).yes),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text(S.of(context).no),
            ),
          ],
        );
      },
    );
  }
}
