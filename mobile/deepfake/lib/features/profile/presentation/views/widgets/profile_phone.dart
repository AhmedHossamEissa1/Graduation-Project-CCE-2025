import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/material.dart';

class ProfilePhone extends StatelessWidget {
  const ProfilePhone({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
            txt: "Phone Number",
            icon: Icons.phone_outlined,
            onTap: () {},
          );
  }
}