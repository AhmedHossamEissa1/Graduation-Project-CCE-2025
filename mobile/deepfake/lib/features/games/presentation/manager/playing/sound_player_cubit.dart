import 'package:flutter_bloc/flutter_bloc.dart';
import 'sound_player_state.dart';


class SoundPlayerCubit extends Cubit<SoundPlayerState> {
  SoundPlayerCubit() : super(SoundPlayerInitial());

  void playPause() {
    if (state is SoundPlayerPlaying) {
      emit(SoundPlayerPaused());
    } else {
      emit(SoundPlayerPlaying());
    }
  }

  void updateProgress(double progress) {
    emit(SoundPlayerProgress(progress));
  }

  void updateVolume() {
    // Add logic for updating volume
  }
}