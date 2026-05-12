import 'package:dart_application_4/domain/models/identity.dart';

class User implements Identity {
  @override
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "address": address,
  };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map["id"] as String,
      name: map["name"] as String,
      email: map["email"] as String,
      phone: map["phone"] as String,
      address: map["address"] as String,
    );
  }

  @override
  String toString() => "$name ($email)";
}