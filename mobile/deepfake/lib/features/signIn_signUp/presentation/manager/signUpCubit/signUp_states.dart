import 'package:deepfake/core/utils/models/user_model/user.dart';

class SignUpStates {}

class InitialSignUpState extends SignUpStates {}

class LoadingSignUp extends SignUpStates {}

class SuccessSignUp extends SignUpStates {
  final UserData user;

  SuccessSignUp({required this.user});
}

class FailSignUp extends SignUpStates {
  final String errorMessage;

  FailSignUp(
      {this.errorMessage = "An error occurred during sign up with Google."});
}
