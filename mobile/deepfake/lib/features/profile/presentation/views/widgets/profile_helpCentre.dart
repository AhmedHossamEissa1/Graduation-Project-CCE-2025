import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfileHelpcentre extends StatelessWidget {
  const ProfileHelpcentre({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
      txt: S.of(context).helpCentre,
      icon: Icons.payment_outlined,
      onTap: () {},
    );
  }
}
