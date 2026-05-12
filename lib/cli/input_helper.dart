import 'dart:io';
import 'package:dart_application_4/domain/models/validators.dart';

String askString(String prompt) {
  while (true) {
    stdout.write('$prompt: ');
    final input = stdin.readLineSync();
    if (isNotEmptyString(input)) {
      return input!.trim();
    }
    print('Ошибка: поле не может быть пустым. Попробуйте ещё раз.');
  }
}


int askPositiveInt(String prompt) {
  while (true) {
    final input = askString(prompt);
    if (isPositiveInteger(input)) {
      return int.parse(input);
    }
    print('Ошибка: введите целое положительное число.');
  }
}


String askEmail(String prompt) {
  while (true) {
    final input = askString(prompt);
    if (isValidEmail(input)) {
      return input;
    }
    print('Ошибка: некорректный email. Попробуйте ещё раз.');
  }
}

DateTime? askOptionalDate(String prompt) {
  while (true) {
    final input = askString('$prompt (YYYY-MM-DD или Enter для пропуска)');
    if (input.isEmpty) return null;
    if (isValidDate(input)) {
      return DateTime.parse(input);
    }
    print('Ошибка: неверный формат даты. Используйте ГГГГ-ММ-ДД.');
  }
}


String? askOptionalString(String prompt) {
  stdout.write('$prompt (Enter для пропуска): ');
  final input = stdin.readLineSync();
  if (input == null || input.trim().isEmpty) return null;
  return input.trim();
}