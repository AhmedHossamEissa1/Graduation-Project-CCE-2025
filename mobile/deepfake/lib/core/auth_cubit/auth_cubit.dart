// import 'package:hive/hive.dart';

// class BoolManager {
//   static final BoolManager _instance = BoolManager._internal();
//   factory BoolManager() => _instance;
  
//   BoolManager._internal(); // Private constructor

//   final Box _box = Hive.box('authBox'); // Open Hive box

//   bool get authValue => _box.get('authValue', defaultValue: false); // Retrieve stored value

//   void makeTrue() {
//     _box.put('authValue', true); // Save to Hive
//   }

//   void makeFalse() {
//     _box.put('authValue', false); // Save to Hive
//   }

//   void toggle() {
//     _box.put('authValue', !authValue); // Toggle and save
//   }
// }
