import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_contactUs.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_darkMode.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_data_row.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_email.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_helpCentre.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_language.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_logOut.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_payment.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_phone.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.of(context).size.height;
    return GradientBackground(
        child: Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(
                height: screenheight * 0.08,
              ),
              Text(
                S.of(context).profile,
                style: Styles.textStyle24.copyWith(fontWeight: FontWeight.w300),
              ),
              SizedBox(
                height: screenheight * 0.05,
              ),
              const ProfileDataRow(),
              SizedBox(
                height: screenheight * 0.03,
              ),
              const Divider(
                color: Colors.white,
                thickness: 2,
              ),
              SizedBox(
                height: screenheight * 0.03,
              ),
              const ProfileLanguage(
                
              ),
              const ProfileDarkmode(),
              const ProfileEmail(),
              const ProfilePhone(),
              const ProfilePayment(),
              const ProfileHelpcentre(),
              const ProfileContactus(),
              const ProfileLogout(),
            ],
          ),
        ),
      ),
    ));
  }
}
