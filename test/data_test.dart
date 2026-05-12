import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_4/data/CRUD.dart';
import 'package:dart_application_4/domain/models/user.dart';

void main() {
  final db = sqlite3.openInMemory();
  db.execute('CREATE TABLE users(id TEXT PRIMARY KEY, name TEXT, email TEXT, phone TEXT, address TEXT)');
  final crud = CRUD(db);

  final user = User(id: '1', name: 'Test', email: 'a@b.com', phone: '123', address: 'addr');
  crud.insertUser(user);

  final all = crud.getAllUsers();
  assert(all.length == 1);
  assert(all.first.name == 'Test');

  final found = crud.getUser('1');
  assert(found != null);

  crud.updateUser(User(id: '1', name: 'Updated', email: 'a@b.com', phone: '123', address: 'addr'));
  final updated = crud.getUser('1');
  assert(updated?.name == 'Updated');

  crud.deleteUser('1');
  assert(crud.getAllUsers().isEmpty);

  db.dispose();
  print('data_test: всё ок');
}