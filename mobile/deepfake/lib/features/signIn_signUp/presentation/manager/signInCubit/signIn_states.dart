import 'package:deepfake/core/utils/models/user_model/user.dart';

abstract class SigninStates {}

class InitialSignInState extends SigninStates {}

class LoadingSignIn extends SigninStates {}

class SuccessSignIn extends SigninStates {
  final UserData user;

  SuccessSignIn({required this.user});
}

class FailSignIn extends SigninStates {
  final String errorMessage;

  FailSignIn({this.errorMessage = "An error occurred during sign in with Google."});
}
