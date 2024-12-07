import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpStates> {
  SignUpCubit() : super(InitialSignUpState());

  Future<void> signUpFun({required email, required password}) async {
    emit(LoadingSignUp());

    await Future.delayed(const Duration(seconds: 2));
    emit(SuccessSignUp());
    // if (email == kEmail && password == kPassword) {
    //   emit(SuccessSignUp());
    // } else {
    //   emit(FailSignUp());
    // }
  }
}
