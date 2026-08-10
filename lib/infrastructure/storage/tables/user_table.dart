import 'package:on_balance/domain/entities/user.dart';

class UserTable {
  static const String createTable = '''
CREATE TABLE $tableName(
  $id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
  $name TEXT NOT NULL,
  $birthDate TEXT NOT NULL,
  $height REAL NOT NULL
);
''';

  static const String tableName = "users";

  static const String id = "id";
  static const String name = "name";
  static const String birthDate = "birth_date";
  static const String height = "height";

  static Map<String, dynamic> toMap(User user) {
    return {
      name: user.name,
      birthDate: user.birthDate.toIso8601String(),
      height: user.height,
    };
  }
}