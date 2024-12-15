import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item_toggle.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfileDarkmode extends StatelessWidget {
  const ProfileDarkmode({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItemToggle(
        txt: S.of(context).darkMode,
        icon: Icons.dark_mode_outlined,
        onTap: () {});
  }
}
