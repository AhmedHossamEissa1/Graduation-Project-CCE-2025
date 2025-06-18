import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

Future<void> clearUserData() async {
  var secureStorage = getIt<FlutterSecureStorage>();
  await secureStorage.deleteAll();
}
