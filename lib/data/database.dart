import 'package:sqlite3/sqlite3.dart';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'CRUD.dart';

class LibraryDatabase {
  final Database sqlite;
  late final CRUD crud;

  LibraryDatabase._(this.sqlite) {
    crud = CRUD(sqlite);
  }

  static LibraryDatabase open({String dataDir = "data"}) {
    Directory(dataDir).createSync(recursive: true);
    final filePath = p.join(dataDir, "LibraryDart");
    return LibraryDatabase._(sqlite3.open(filePath));
  }

  void createTables() {
    sqlite.execute("""
      CREATE TABLE IF NOT EXISTS users(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        phone TEXT NOT NULL,
        address TEXT NOT NULL
      )
    """);

    sqlite.execute("""
      CREATE TABLE IF NOT EXISTS authors(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        bio TEXT,
        birthDate TEXT
      )
    """);

    sqlite.execute("""
      CREATE TABLE IF NOT EXISTS genres(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT
      )
    """);

    sqlite.execute("""
      CREATE TABLE IF NOT EXISTS books(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        authorId TEXT NOT NULL,
        genreId TEXT NOT NULL,
        year INTEGER NOT NULL,
        isbn TEXT NOT NULL,
        totalCopies INTEGER NOT NULL,
        availableCopies INTEGER NOT NULL,
        FOREIGN KEY (authorId) REFERENCES authors(id),
        FOREIGN KEY (genreId) REFERENCES genres(id)
      )
    """);
  }

  void dispose() {
    sqlite.dispose();
  }
}