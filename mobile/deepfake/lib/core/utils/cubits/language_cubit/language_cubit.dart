import 'dart:developer';

import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/cubits/language_cubit/language_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<LanguageStates> {
  LanguageCubit() : super(
     SharedPreferencesSingleton.getBool(kIsArabicLanguage) ? ArabicStates(): EnglishStates()
    );

  void toggleLanguage() {

        final bool isArabic = state is ArabicStates;
    SharedPreferencesSingleton.setBool(kIsArabicLanguage, !isArabic);
    // log( "is arabic in shared pref cubit" + isArabic.toString());

    if (!isArabic) {
      emit(ArabicStates());
    }
    else{
      emit(EnglishStates());
    }
    
    // else if (state is EnglishStates ) {
    //   log(state.toString());
    //   emit(ArabicStates());
    //   SharedPreferencesSingleton.setBool(kIsArabicLanguage, true);
    // } else if (state is ArabicStates) {
    //   log(state.toString());
    //   emit(EnglishStates());
    //   SharedPreferencesSingleton.setBool(kIsArabicLanguage, false);
    // }
    // else{
    //   emit(EnglishStates());
    // }
  }
}
