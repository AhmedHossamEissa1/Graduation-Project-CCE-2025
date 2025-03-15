import 'package:deepfake/core/utils/entities/user_entity.dart';

abstract class AuthRepo {
  Future<UserEntity> isAuthorized();
}
