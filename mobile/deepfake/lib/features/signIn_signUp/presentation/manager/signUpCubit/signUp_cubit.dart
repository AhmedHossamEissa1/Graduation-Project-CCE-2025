import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpStates> {
  SignUpCubit(this.authRepo) : super(InitialSignUpState());

  final SocialAuthRepo authRepo;


    Future<void> signInWithGoogle() async {
      emit(LoadingSignUp());
      final result = await authRepo.signInWithGoogle();
      result.fold(
        (failure) => emit(FailSignUp(errorMessage: failure.message)),
        (user) => emit(SuccessSignUp(user: user)),
      );
    }
  
}
