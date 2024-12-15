import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfileContactus extends StatelessWidget {
  const ProfileContactus({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
      txt: S.of(context).contactUs,
      icon: Icons.contact_support,
      onTap: () {},
    );
  }
}
