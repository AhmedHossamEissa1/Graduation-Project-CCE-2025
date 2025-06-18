import 'dart:convert';
import 'dart:developer';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

Future<UserEntity?> getUserData() async {
  var secureStorage = getIt<FlutterSecureStorage>();
  try {
    final userJson = await secureStorage.read(key: kUserDataKey);
    if (userJson != null) {
      final userMap = jsonDecode(userJson);
      return UserEntity.fromJson(userMap);
    }
  } catch (e) {
    log("Error retrieving user data: $e");
  }
  return null;
}
