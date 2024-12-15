import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfilePhone extends StatelessWidget {
  const ProfilePhone({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
            txt: S.of(context).phoneNumber,
            icon: Icons.phone_outlined,
            onTap: () {},
          );
  }
}