// import 'package:hive/hive.dart';
import 'package:deepfake/core/utils/models/user_model/user_model.dart';

// part 'user_entity.g.dart';

// @HiveType(typeId: 0) // Ensure this is a unique ID for this entity
// class UserEntity extends HiveObject {
class UserEntity {
  // @HiveField(0)
  final int? id;

  // @HiveField(1)
  final String? firstName;

  // @HiveField(2)
  final String? lastName;

  // @HiveField(3)
  final String? email;

  // @HiveField(4)
  final String? country;

  // @HiveField(5)
  final String? authorizedMessage;

  // @HiveField(6)
  final String? password;

  UserEntity({
    required this.id,
    required this.country,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.authorizedMessage,
    required this.password,
  });

  factory UserEntity.fromModel(UserModel model) {
    return UserEntity(
      email: model.user!.email,
      firstName: model.user!.firstName,
      lastName: model.user!.lastName,
      id: model.user!.id,
      country: model.user!.country,
      authorizedMessage: model.message,
      password: model.user!.password,
    );
  }

  /// Convert this `UserEntity` to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'country': country,
      'authorizedMessage': authorizedMessage,
      'password': password,
    };
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      country: json['country'],
      authorizedMessage: json['authorizedMessage'],
      password: json['password'],
    );
  }
}
