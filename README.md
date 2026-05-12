# Библиотека

Предметная область: управление библиотекой (пользователи, авторы, жанры, книги).

## Структура папок

lib/
  src/
    domain/
      models/          — модели (User, Author, Genre, Book)
      validators/      — чистые функции валидации
    data/
      database.dart    — открытие БД, создание таблиц
      CRUD.dart        — операции crud
    cli/
      menu.dart        — интерактивное меню
      input_helper.dart — вспомогательные функции ввода с проверками
bin/
  main.dart            — точка входа
test/
  domain_test.dart     — тесты моделей
  validation_test.dart — тесты валидаторов
  data_test.dart       — тесты CRUD в памяти

## Слои

- domain — модели и валидаторы, не зависит от БД и консоли
- data — SQLite и CRUD, импортирует domain
- cli — меню и ввод, импортирует domain и data

## Валидации

- isNotEmptyString — обязательное текстовое поле
- isPositiveInteger — число больше 0
- isValidEmail — формат email
- isValidDate — корректная дата

## Тесты

- domain_test.dart — toMap/fromMap моделей
- validation_test.dart — валидные и невалидные сценарии
- data_test.dart — вставка и чтение из временной SQLite