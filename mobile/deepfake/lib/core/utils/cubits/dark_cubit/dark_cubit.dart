import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/cubits/dark_cubit/dark_stataes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeModeStates> {
  ThemeCubit()
      : super(
          SharedPreferencesSingleton.getBool(kisDarkmode)
              ? DarktMode()
              : LightMode(),
        );
  void toggleDarkMode() {
    final bool isDarkMode = state is DarktMode;
    SharedPreferencesSingleton.setBool(kisDarkmode, !isDarkMode);
    if (isDarkMode) {
      emit(LightMode());
    } else {
      emit(DarktMode());
    }
    // if (state is LightMode) {
    //   emit(DarktMode());
    // } else if (state is DarktMode) {
    //   emit(LightMode());
    // } else {
    //   emit(LightMode());
    // }
  }
}
