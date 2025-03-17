import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninCubit extends Cubit<SigninStates> {
  SigninCubit() : super(InitialSignInState());

  Future<void> signInFun({required email, required password}) async {
    emit(LoadingSignIn());

    await Future.delayed(const Duration(seconds: 2));
    if (email == kEmail && password == kPassword) {
      emit(SuccessSignIn());
    } else {
      emit(FailSignIn());
    }
  }
}
