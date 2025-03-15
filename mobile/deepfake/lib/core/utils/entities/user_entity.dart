import 'package:deepfake/core/utils/models/user_model/user_model.dart';

class UserEntity {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? country;

  final String? authorizedMessage;

  UserEntity(
      {required this.id,
      required this.country,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.authorizedMessage});

  factory UserEntity.fromModel(UserModel model) {
    return UserEntity(
      email: model.user!.email,
      firstName: model.user!.firstName,
      lastName: model.user!.lastName,
      id: model.user!.id,
      country: model.user!.country,
      authorizedMessage: model.message,
    );
  }
}
