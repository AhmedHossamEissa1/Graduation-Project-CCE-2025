import 'package:deepfake/core/utils/cubits/dark_cubit/dark_stataes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeModeStates> {
  ThemeCubit() : super(LightMode());
  void toggleDarkMode() {
    if (state is LightMode) {
      emit(DarktMode());
    } else if (state is DarktMode) {
      emit(LightMode());
    } else {
      emit(LightMode());
    }
  }
}
