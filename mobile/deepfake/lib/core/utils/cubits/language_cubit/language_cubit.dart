import 'dart:developer';

import 'package:deepfake/core/utils/cubits/language_cubit/language_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<LanguageStates> {
  LanguageCubit() : super(EnglishStates());

  void toggleLanguage() {
    if (state is EnglishStates) {
      log(state.toString());
      emit(ArabicStates());
    } else if (state is ArabicStates) {
      log(state.toString());
      emit(EnglishStates());
    }
    else{
      emit(EnglishStates());
    }
  }
}
