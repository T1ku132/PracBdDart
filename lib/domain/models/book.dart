import 'package:dart_application_4/domain/models/identity.dart';

class Book implements Identity {
  @override
  final String id;
  final String title;
  final String authorId;
  final String genreId;
  final int year;
  final String isbn;
  final int totalCopies;
  final int availableCopies;

  Book({
    required this.id,
    required this.title,
    required this.authorId,
    required this.genreId,
    required this.year,
    required this.isbn,
    required this.totalCopies,
    required this.availableCopies,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "authorId": authorId,
    "genreId": genreId,
    "year": year,
    "isbn": isbn,
    "totalCopies": totalCopies,
    "availableCopies": availableCopies,
  };

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map["id"] as String,
      title: map["title"] as String,
      authorId: map["authorId"] as String,
      genreId: map["genreId"] as String,
      year: map["year"] as int,
      isbn: map["isbn"] as String,
      totalCopies: map["totalCopies"] as int,
      availableCopies: map["availableCopies"] as int,
    );
  }

  @override
  String toString() => "$title (${year}г.)";
}