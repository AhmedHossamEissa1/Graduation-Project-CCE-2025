import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfileEmail extends StatelessWidget {
  const ProfileEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
            txt: S.of(context).email,
            icon: Icons.email_outlined,
            onTap: () {},
          );
  }
}