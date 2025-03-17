// import 'package:deepfake/core/services/user_model.dart';
// import 'package:hive/hive.dart';

// Future<UserModel?> getUser() async {
//   await Hive.deleteBoxFromDisk('userBox');
//   var userBox = await Hive.openBox<UserModel>('userBox');
//   return userBox.get('currentUser');
// }

// Future<void> logout() async {
//   var userBox = await Hive.openBox<UserModel>('userBox');
//   await userBox.clear(); // Clear all data from the user box
// }
