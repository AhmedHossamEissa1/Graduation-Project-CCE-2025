import 'dart:developer';

import 'package:deepfake/core/utils/models/user_model/user.dart';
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
      (firebaseUser) async {
        // Now map to your model AND pass to backend
        final userData = UserData(
          id: firebaseUser.uid.hashCode,
          email: firebaseUser.email ?? '',
          firstName: (firebaseUser.displayName ?? '').split(' ').first,
          lastName: (firebaseUser.displayName ?? '').split(' ').length > 1
              ? firebaseUser.displayName!.split(' ').sublist(1).join(' ')
              : '',
          country: 'Egypt',
          password: firebaseUser.uid,
          photoURL: firebaseUser.photoURL,
          uid: firebaseUser.uid,
        );

        log(userData.email.toString());
        log(userData.password.toString());
        log(userData.country.toString());
        log(userData.firstName.toString());
        log(userData.lastName.toString());




        emit(SuccessSignIn(user: userData));
      },
    );
  }
}
