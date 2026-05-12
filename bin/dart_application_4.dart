import 'package:dart_application_4/data/database.dart';
import 'package:dart_application_4/cli/menu.dart';

void main() {
  final db = LibraryDatabase.open();
  db.createTables();
  final menu = Menu(db);
  menu.run();
  db.dispose();
}