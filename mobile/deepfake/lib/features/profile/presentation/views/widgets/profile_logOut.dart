import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/material.dart';

class ProfileLogout extends StatelessWidget {
  const ProfileLogout({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
            txt: "Log Out",
            icon: Icons.logout_outlined,
            onTap: () {},
          );
  }
}