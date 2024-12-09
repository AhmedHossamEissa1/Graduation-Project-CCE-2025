import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/material.dart';

class ProfileHelpcentre extends StatelessWidget {
  const ProfileHelpcentre({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
      txt: "Help Centre",
      icon: Icons.payment_outlined,
      onTap: () {},
    );
  }
}
