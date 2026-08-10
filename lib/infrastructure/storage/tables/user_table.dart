class UserTable {
  static const String createTable =
      '''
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
}
