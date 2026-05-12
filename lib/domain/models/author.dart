import 'package:dart_application_4/domain/models/identity.dart';

class Author implements Identity {
  @override
  final String id;
  final String name;
  final String? bio;
  final DateTime? birthDate;

  Author({
    required this.id,
    required this.name,
    this.bio,
    this.birthDate,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "bio": bio,
    "birthDate": birthDate?.toIso8601String(),
  };

  factory Author.fromMap(Map<String, dynamic> map) {
    return Author(
      id: map["id"] as String,
      name: map["name"] as String,
      bio: map["bio"] as String?,
      birthDate: map["birthDate"] != null 
          ? DateTime.parse(map["birthDate"] as String) 
          : null,
    );
  }

  @override
  String toString() => name;
}