import 'package:dart_application_4/domain/models/user.dart';
import 'package:dart_application_4/domain/models/author.dart';
import 'package:dart_application_4/domain/models/genre.dart';
import 'package:dart_application_4/domain/models/book.dart';

void main() {
  final user = User(id: '1', name: 'Test', email: 'a@b.com', phone: '123', address: 'addr');
  final map = user.toMap();
  final fromMap = User.fromMap(map);
  assert(fromMap.id == user.id);
  assert(fromMap.name == user.name);

  final author = Author(id: '1', name: 'Author', bio: 'bio', birthDate: DateTime(2000, 1, 1));
  final authorMap = author.toMap();
  final authorFromMap = Author.fromMap(authorMap);
  assert(authorFromMap.birthDate?.year == 2000);

  final genre = Genre(id: '1', name: 'Genre');
  final genreMap = genre.toMap();
  final genreFromMap = Genre.fromMap(genreMap);
  assert(genreFromMap.name == 'Genre');

  final book = Book(id: '1', title: 'Book', authorId: '1', genreId: '1', year: 2000, isbn: '123', totalCopies: 5, availableCopies: 3);
  final bookMap = book.toMap();
  final bookFromMap = Book.fromMap(bookMap);
  assert(bookFromMap.title == 'Book');

  print('domain_test: всё ок');
}