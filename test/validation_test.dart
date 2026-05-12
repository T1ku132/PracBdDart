import 'package:dart_application_4/domain/models/validators.dart';

void main() {
  assert(isNotEmptyString('hello') == true);
  assert(isNotEmptyString('') == false);
  assert(isNotEmptyString(null) == false);

  assert(isPositiveInteger('5') == true);
  assert(isPositiveInteger('0') == false);
  assert(isPositiveInteger('-1') == false);
  assert(isPositiveInteger('abc') == false);

  assert(isValidEmail('a@b.com') == true);
  assert(isValidEmail('notemail') == false);

  assert(isValidDate('2024-01-01') == true);
  assert(isValidDate('bad') == false);

  print('validation_test: всё ок');
}