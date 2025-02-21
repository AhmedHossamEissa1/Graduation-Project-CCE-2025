import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/cubits/dark_cubit/dark_cubit.dart';
import 'package:deepfake/core/utils/cubits/dark_cubit/dark_stataes.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item_toggle.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileDarkmode extends StatelessWidget {
  const ProfileDarkmode({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeModeStates>(
      builder: (context, state) {
        return ProfileItemToggle(
            switcherValue: SharedPreferencesSingleton.getBool(kisDarkmode),
            txt: S.of(context).darkMode,
            icon: Icons.dark_mode_outlined,
            onTap: () {
              BlocProvider.of<ThemeCubit>(context).toggleDarkMode();
            });
      },
    );
  }
}
