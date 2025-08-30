import 'dart:convert';

class UserData {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? country;
  String? photoURL;
  String? uid;

  UserData({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.country,
    this.photoURL,
    this.uid,
  });

  factory UserData.fromMap(Map<String, dynamic> data) => UserData(
        id: data['id'] as int?,
        firstName: data['first_name'] as String?,
        lastName: data['last_name'] as String?,
        email: data['email'] as String?,
        password: data['password'] as String?,
        country: data['country'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'Id': id,
        'first name': firstName,
        'last name': lastName,
        'email': email,
        'password': password,
        'country': country,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [UserData].
  factory UserData.fromJson(String data) {
    return UserData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [UserData] to a JSON string.
  String toJson() => json.encode(toMap());
}
