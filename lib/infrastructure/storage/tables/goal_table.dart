import 'package:on_balance/domain/entities/goal.dart';
import 'package:on_balance/infrastructure/storage/tables/user_table.dart';

class GoalTable {
  static const String createTable = '''
CREATE TABLE $tableName(
  $id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
  $userId INTEGER NOT NULL,
  $bodyFat REAL,
  $bmi REAL,
  $weight REAL,
  FOREIGN KEY ($userId) REFERENCES ${UserTable.tableName}(${UserTable.id})
);
''';

  static const String tableName = "goals";

  static const String id = "id";
  static const String userId = "user_id";

  static const String bodyFat = "body_fat";
  static const String bmi = "bmi";
  static const String weight = "weight";

  static Map<String, dynamic> toMap(Goal goal) {
    return {
      userId: goal.userId,
      bodyFat: goal.bodyFat,
      bmi: goal.bmi,
      weight: goal.weight,
    };
  }
}