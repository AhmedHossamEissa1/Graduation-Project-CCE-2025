import 'dart:convert';

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? country;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.country,
  });

  factory User.fromMap(Map<String, dynamic> data) => User(
        id: data['Id'] as int?,
        firstName: data['first name'] as String?,
        lastName: data['last name'] as String?,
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
  /// Parses the string and returns the resulting Json object as [User].
  factory User.fromJson(String data) {
    return User.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [User] to a JSON string.
  String toJson() => json.encode(toMap());
}
