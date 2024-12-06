import 'package:deepfake/features/signIn/presentation/manager/signInCubit/signIn_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const kEmail = "a@gmail.com";
const kPassword = "123";

class SigninCubit extends Cubit<SigninStates> {
  SigninCubit() : super(InitialSignInState());

  void signInFun({required email, required password}) async {
    emit(LoadingSignIn());
    await Future.delayed(const Duration(seconds: 2));
    if (email == kEmail && password == kPassword) {
      emit(SuccessSignIn());
    } else {
      emit(FailSignIn());
    }
  }
}
