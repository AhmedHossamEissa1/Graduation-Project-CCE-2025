import 'dart:developer';

import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/cubits/language_cubit/language_cubit.dart';
import 'package:deepfake/core/utils/cubits/language_cubit/language_states.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item_toggle.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileLanguage extends StatelessWidget {
  const ProfileLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageStates>(
      builder: (context, state) {
        return ProfileItemToggle(
          switcherValue: SharedPreferencesSingleton.getBool(kIsArabicLanguage),
          txt: S.of(context).language,
          icon: Icons.language_outlined,
          onTap: () {
            log("press language changer");
            BlocProvider.of<LanguageCubit>(context).toggleLanguage();
          },
        );
      },
    );
  }
}
