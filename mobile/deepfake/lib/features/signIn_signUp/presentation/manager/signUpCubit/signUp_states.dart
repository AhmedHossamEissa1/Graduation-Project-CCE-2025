import 'package:firebase_auth/firebase_auth.dart';

class SignUpStates {}

class InitialSignUpState extends SignUpStates {}

class LoadingSignUp extends SignUpStates {}

class SuccessSignUp extends SignUpStates {
  final User user;

  SuccessSignUp({required this.user});
}

class FailSignUp extends SignUpStates {
  final String errorMessage;

  FailSignUp(
      {this.errorMessage = "An error occurred during sign up with Google."});
}
