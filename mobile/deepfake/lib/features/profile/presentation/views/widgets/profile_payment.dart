import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/material.dart';

class ProfilePayment extends StatelessWidget {
  const ProfilePayment({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileItem(
            txt: "Payment Methods",
            icon: Icons.payment_outlined,
            onTap: () {},
          );
  }
}