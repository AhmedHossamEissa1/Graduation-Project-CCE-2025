import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninCubit extends Cubit<SigninStates> {
  SigninCubit(this.authRepo) : super(InitialSignInState());

    final SocialAuthRepo authRepo;

  Future<void> signInWithGoogle() async {
    emit(LoadingSignIn());
    final result = await authRepo.signInWithGoogle();
    result.fold(
      (failure) => emit(FailSignIn(errorMessage: failure.message)),
      (user) => emit(SuccessSignIn(user: user)),
    );
  }
}
