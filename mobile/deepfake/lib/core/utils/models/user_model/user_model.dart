import 'dart:convert';

import 'package:deepfake/core/utils/entities/user_entity.dart';

import 'user.dart';

class UserModel {
  String? message;
  UserData? user;

  UserModel({this.message, this.user});

  factory UserModel.fromMap(Map<String, dynamic> data) => UserModel(
        message: data['message'] as String?,
        user: data['user'] == null
            ? null
            : UserData.fromMap(data['user'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toMap() => {
        'message': message,
        'user': user?.toMap(),
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [UserModel].
  factory UserModel.fromJson(String data) {
    return UserModel.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  UserEntity toEntity(UserModel model) {
    return UserEntity.fromModel(model);
  }

  /// `dart:convert`
  ///
  /// Converts [UserModel] to a JSON string.
  String toJson() => json.encode(toMap());
}
