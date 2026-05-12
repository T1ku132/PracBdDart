import 'dart:io';
import 'package:dart_application_4/data/database.dart';
import 'package:dart_application_4/domain/models/user.dart';
import 'package:dart_application_4/domain/models/author.dart';
import 'package:dart_application_4/domain/models/genre.dart';
import 'package:dart_application_4/domain/models/book.dart';
import 'package:dart_application_4/cli/input_helper.dart';

class Menu {
  final LibraryDatabase db;

  Menu(this.db);

  void run() {
    print('Добро пожаловать в библиотеку');
    while (true) {
      print('\nГЛАВНОЕ МЕНЮ');
      print('1 - Пользователи');
      print('2 - Авторы');
      print('3 - Жанры');
      print('4 - Книги');
      print('5 - Показать всё из БД');
      print('0 - Выход');
      final choice = stdin.readLineSync();
      switch (choice) {
        case '1': _usersMenu(); break;
        case '2': _authorsMenu(); break;
        case '3': _genresMenu(); break;
        case '4': _booksMenu(); break;
        case '5': _showAll(); break;
        case '0': return;
        default: print('Неверный выбор');
      }
    }
  }

  void _showAll() {
    print('\nВСЕ ДАННЫЕ БИБЛИОТЕКИ');
    print('\nПользователи:');
    final users = db.crud.getAllUsers();
    users.isEmpty ? print('  пусто') : users.forEach((u) => print('  $u'));
    print('\nАвторы:');
    final authors = db.crud.getAllAuthors();
    authors.isEmpty ? print('  пусто') : authors.forEach((a) => print('  $a'));
    print('\nЖанры:');
    final genres = db.crud.getAllGenres();
    genres.isEmpty ? print('  пусто') : genres.forEach((g) => print('  $g'));
    print('\nКниги:');
    final books = db.crud.getAllBooks();
    books.isEmpty ? print('  пусто') : books.forEach((b) => print('  $b'));
  }

  void _usersMenu() {
    while (true) {
      print('\nПОЛЬЗОВАТЕЛИ');
      print('1 - Показать всех');
      print('2 - Найти по ID');
      print('3 - Добавить');
      print('4 - Изменить');
      print('5 - Удалить');
      print('0 - Назад');
      final c = stdin.readLineSync();
      switch (c) {
        case '1':
          final users = db.crud.getAllUsers();
          users.isEmpty ? print('Список пуст') : users.forEach(print);
          break;
        case '2':
          final id = askString('Введите ID');
          print(db.crud.getUser(id) ?? 'Не найден');
          break;
        case '3':
          final id = askString('ID');
          final name = askString('Имя');
          final email = askEmail('Email');
          final phone = askString('Телефон');
          final address = askString('Адрес');
          db.crud.insertUser(User(id: id, name: name, email: email, phone: phone, address: address));
          print('Пользователь добавлен');
          break;
        case '4':
          final id = askString('Введите ID пользователя');
          final existing = db.crud.getUser(id);
          if (existing == null) { print('Не найден'); break; }
          final name = askString('Имя (${existing.name})');
          final email = askEmail('Email (${existing.email})');
          final phone = askString('Телефон (${existing.phone})');
          final address = askString('Адрес (${existing.address})');
          db.crud.updateUser(User(id: id, name: name, email: email, phone: phone, address: address));
          print('Обновлён');
          break;
        case '5':
          final id = askString('Введите ID для удаления');
          db.crud.deleteUser(id);
          print('Удалён');
          break;
        case '0': return;
        default: print('Неверный выбор');
      }
    }
  }

  void _authorsMenu() {
    while (true) {
      print('\nАВТОРЫ');
      print('1 - Показать всех');
      print('2 - Найти по ID');
      print('3 - Добавить');
      print('4 - Изменить');
      print('5 - Удалить');
      print('0 - Назад');
      final c = stdin.readLineSync();
      switch (c) {
        case '1':
          final list = db.crud.getAllAuthors();
          list.isEmpty ? print('Список пуст') : list.forEach(print);
          break;
        case '2':
          final id = askString('Введите ID');
          print(db.crud.getAuthor(id) ?? 'Не найден');
          break;
        case '3':
          final id = askString('ID');
          final name = askString('Имя');
          final bio = askOptionalString('Биография');
          final birthDate = askOptionalDate('Дата рождения');
          db.crud.insertAuthor(Author(id: id, name: name, bio: bio, birthDate: birthDate));
          print('Автор добавлен');
          break;
        case '4':
          final id = askString('ID автора');
          final existing = db.crud.getAuthor(id);
          if (existing == null) { print('Не найден'); break; }
          final name = askString('Имя (${existing.name})');
          final bio = askOptionalString('Биография (${existing.bio ?? "нет"})');
          final birthDate = askOptionalDate('Дата рождения (${existing.birthDate?.toIso8601String() ?? "нет"})');
          db.crud.updateAuthor(Author(id: id, name: name, bio: bio, birthDate: birthDate));
          print('Обновлён');
          break;
        case '5':
          final id = askString('ID для удаления');
          db.crud.deleteAuthor(id);
          print('Удалён');
          break;
        case '0': return;
        default: print('Неверный выбор');
      }
    }
  }

  void _genresMenu() {
    while (true) {
      print('\n ЖАНРЫ');
      print('1 - Показать все');
      print('2 - Найти по ID');
      print('3 - Добавить');
      print('4 - Изменить');
      print('5 - Удалить');
      print('0 - Назад');
      final c = stdin.readLineSync();
      switch (c) {
        case '1':
          final list = db.crud.getAllGenres();
          list.isEmpty ? print('Список пуст') : list.forEach(print);
          break;
        case '2':
          final id = askString('ID');
          print(db.crud.getGenre(id) ?? 'Не найден');
          break;
        case '3':
          final id = askString('ID');
          final name = askString('Название');
          final desc = askOptionalString('Описание');
          db.crud.insertGenre(Genre(id: id, name: name, description: desc));
          print('Жанр добавлен');
          break;
        case '4':
          final id = askString('ID жанра');
          final e = db.crud.getGenre(id);
          if (e == null) { print('Не найден'); break; }
          final name = askString('Название (${e.name})');
          final desc = askOptionalString('Описание (${e.description ?? "нет"})');
          db.crud.updateGenre(Genre(id: id, name: name, description: desc));
          print('Обновлён');
          break;
        case '5':
          final id = askString('ID для удаления');
          db.crud.deleteGenre(id);
          print('Удалён');
          break;
        case '0': return;
        default: print('Неверный выбор');
      }
    }
  }

  void _booksMenu() {
    while (true) {
      print('\nКНИГИ ');
      print('1 - Показать все');
      print('2 - Найти по ID');
      print('3 - Добавить');
      print('4 - Изменить');
      print('5 - Удалить');
      print('0 - Назад');
      final c = stdin.readLineSync();
      switch (c) {
        case '1':
          final list = db.crud.getAllBooks();
          list.isEmpty ? print('Список пуст') : list.forEach(print);
          break;
        case '2':
          final id = askString('ID');
          print(db.crud.getBook(id) ?? 'Не найдена');
          break;
        case '3':
          final id = askString('ID');
          final title = askString('Название');
          final authorId = askString('ID автора');
          final genreId = askString('ID жанра');
          final year = askPositiveInt('Год издания');
          final isbn = askString('ISBN');
          final total = askPositiveInt('Всего экземпляров');
          final avail = askPositiveInt('Доступно экземпляров');
          db.crud.insertBook(Book(
            id: id, title: title, authorId: authorId, genreId: genreId,
            year: year, isbn: isbn, totalCopies: total, availableCopies: avail,
          ));
          print('Книга добавлена');
          break;
        case '4':
          final id = askString('ID книги');
          final e = db.crud.getBook(id);
          if (e == null) { print('Не найдена'); break; }
          final title = askString('Название (${e.title})');
          final authorId = askString('ID автора (${e.authorId})');
          final genreId = askString('ID жанра (${e.genreId})');
          final year = askPositiveInt('Год (${e.year})');
          final isbn = askString('ISBN (${e.isbn})');
          final total = askPositiveInt('Всего копий (${e.totalCopies})');
          final avail = askPositiveInt('Доступно (${e.availableCopies})');
          db.crud.updateBook(Book(
            id: id, title: title, authorId: authorId, genreId: genreId,
            year: year, isbn: isbn, totalCopies: total, availableCopies: avail,
          ));
          print('Обновлена');
          break;
        case '5':
          final id = askString('ID для удаления');
          db.crud.deleteBook(id);
          print('Удалена');
          break;
        case '0': return;
        default: print('Неверный выбор');
      }
    }
  }
}