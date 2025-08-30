import 'package:dartz/dartz.dart';
import 'package:deepfake/core/errors/failure.dart';
import 'package:deepfake/core/utils/models/user_model/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class SocialAuthRepo {
  Future<Either<Failure, User>> signInWithGoogle();
}
