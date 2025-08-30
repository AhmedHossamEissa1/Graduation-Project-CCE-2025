import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:deepfake/core/services/firebase_auth_service.dart';
import 'package:deepfake/core/utils/models/user_model/user.dart';
import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SocialAuthRepoImpl extends SocialAuthRepo {
  final FirebaseAuthService firebaseAuthService;

  SocialAuthRepoImpl({required this.firebaseAuthService});

  @override
  Future<Either<Failure, User>> signInWithGoogle() async {
    try {
      final User user = await firebaseAuthService.signInWithGoogle();

      // Split display name into first and last name
      // final fullName = user.displayName ?? '';
      // final nameParts = fullName.split(' ');
      // final firstName = nameParts.isNotEmpty ? nameParts.first : '';
      // final lastName =
      //     nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

      return right(
        // UserData(
        //   id: user.uid
        //       .hashCode, // Convert UID to int using hashCode instead of parsing
        //   email: user.email ?? '',
        //   firstName: firstName,
        //   lastName: lastName,
        //   country: 'Egypt',
        //   password: user.uid,
        // ),
        user
      );
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthException during Google sign-in: ${e.code} - ${e.message}");
      return left(ServerFailure(
        message: "Firebase Auth Error: ${e.message ?? 'Unknown error'}",
      ));
    } catch (e) {
      log("Error during Google sign-in: $e");
      return left(ServerFailure(
        message: "An error occurred during sign in with Google: $e",
      ));
    }
  }
}
