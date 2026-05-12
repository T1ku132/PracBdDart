
bool isNotEmptyString(String? value) =>
    value != null && value.trim().isNotEmpty;


bool isPositiveInteger(String? value) {
  if (value == null) return false;
  final n = int.tryParse(value.trim());
  return n != null && n > 0;
}


bool isValidEmail(String? value) {
  if (value == null) return false;
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim());
}

bool isValidDate(String? value) {
  if (value == null) return false;
  return DateTime.tryParse(value.trim()) != null;
}