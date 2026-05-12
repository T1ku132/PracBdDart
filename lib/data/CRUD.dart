import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_4/domain/models/user.dart';
import 'package:dart_application_4/domain/models/author.dart';
import 'package:dart_application_4/domain/models/genre.dart';
import 'package:dart_application_4/domain/models/book.dart';

class CRUD {
  final Database sqlite;

  CRUD(this.sqlite);

  void insertUser(User user) {
    sqlite.execute(
      'INSERT OR REPLACE INTO users(id, name, email, phone, address) VALUES(?, ?, ?, ?, ?)',
      [user.id, user.name, user.email, user.phone, user.address],
    );
  }

  List<User> getAllUsers() {
    final result = sqlite.select('SELECT * FROM users');
    return result.map((row) => User.fromMap(row)).toList();
  }

  User? getUser(String id) {
    final result = sqlite.select('SELECT * FROM users WHERE id=?', [id]);
    return result.isNotEmpty ? User.fromMap(result.first) : null;
  }

  void updateUser(User user) {
    sqlite.execute(
      'UPDATE users SET name=?, email=?, phone=?, address=? WHERE id=?',
      [user.name, user.email, user.phone, user.address, user.id],
    );
  }

  void deleteUser(String id) {
    sqlite.execute('DELETE FROM users WHERE id=?', [id]);
  }

  void insertAuthor(Author author) {
    sqlite.execute(
      'INSERT OR REPLACE INTO authors(id, name, bio, birthDate) VALUES(?, ?, ?, ?)',
      [author.id, author.name, author.bio, author.birthDate?.toIso8601String()],
    );
  }

  List<Author> getAllAuthors() {
    final result = sqlite.select('SELECT * FROM authors');
    return result.map((row) => Author.fromMap(row)).toList();
  }

  Author? getAuthor(String id) {
    final result = sqlite.select('SELECT * FROM authors WHERE id=?', [id]);
    return result.isNotEmpty ? Author.fromMap(result.first) : null;
  }

  void updateAuthor(Author author) {
    sqlite.execute(
      'UPDATE authors SET name=?, bio=?, birthDate=? WHERE id=?',
      [author.name, author.bio, author.birthDate?.toIso8601String(), author.id],
    );
  }

  void deleteAuthor(String id) {
    sqlite.execute('DELETE FROM authors WHERE id=?', [id]);
  }

  void insertGenre(Genre genre) {
    sqlite.execute(
      'INSERT OR REPLACE INTO genres(id, name, description) VALUES(?, ?, ?)',
      [genre.id, genre.name, genre.description],
    );
  }

  List<Genre> getAllGenres() {
    final result = sqlite.select('SELECT * FROM genres');
    return result.map((row) => Genre.fromMap(row)).toList();
  }

  Genre? getGenre(String id) {
    final result = sqlite.select('SELECT * FROM genres WHERE id=?', [id]);
    return result.isNotEmpty ? Genre.fromMap(result.first) : null;
  }

  void updateGenre(Genre genre) {
    sqlite.execute(
      'UPDATE genres SET name=?, description=? WHERE id=?',
      [genre.name, genre.description, genre.id],
    );
  }

  void deleteGenre(String id) {
    sqlite.execute('DELETE FROM genres WHERE id=?', [id]);
  }

  void insertBook(Book book) {
    sqlite.execute(
      'INSERT OR REPLACE INTO books(id, title, authorId, genreId, year, isbn, totalCopies, availableCopies) VALUES(?, ?, ?, ?, ?, ?, ?, ?)',
      [book.id, book.title, book.authorId, book.genreId, book.year, book.isbn, book.totalCopies, book.availableCopies],
    );
  }

  List<Book> getAllBooks() {
    final result = sqlite.select('SELECT * FROM books');
    return result.map((row) => Book.fromMap(row)).toList();
  }

  Book? getBook(String id) {
    final result = sqlite.select('SELECT * FROM books WHERE id=?', [id]);
    return result.isNotEmpty ? Book.fromMap(result.first) : null;
  }

  void updateBook(Book book) {
    sqlite.execute(
      'UPDATE books SET title=?, authorId=?, genreId=?, year=?, isbn=?, totalCopies=?, availableCopies=? WHERE id=?',
      [book.title, book.authorId, book.genreId, book.year, book.isbn, book.totalCopies, book.availableCopies, book.id],
    );
  }

  void deleteBook(String id) {
    sqlite.execute('DELETE FROM books WHERE id=?', [id]);
  }
}