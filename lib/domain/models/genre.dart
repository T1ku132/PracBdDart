import 'package:dart_application_4/domain/models/identity.dart';

class Genre implements Identity {
  @override
  final String id;
  final String name;
  final String? description;

  Genre({
    required this.id,
    required this.name,
    this.description,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "description": description,
  };

  factory Genre.fromMap(Map<String, dynamic> map) {
    return Genre(
      id: map["id"] as String,
      name: map["name"] as String,
      description: map["description"] as String?,
    );
  }

  @override
  String toString() => name;
}