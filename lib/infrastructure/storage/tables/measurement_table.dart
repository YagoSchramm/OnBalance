import 'package:on_balance/domain/entities/measurement.dart';
import 'package:on_balance/infrastructure/storage/tables/user_table.dart';

class MeasurementTable {
  static const String createTable = '''
CREATE TABLE $tableName(
  $id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
  $userId INTEGER NOT NULL,
  $measuredAt TEXT NOT NULL,

  $weight REAL NOT NULL,
  $bodyFat REAL,
  $bmi REAL,
  $muscleMass REAL,
  $bodyWater REAL,
  $boneMass REAL,
  $visceralFat REAL,
  $basalMetabolicRate REAL,

  FOREIGN KEY ($userId) REFERENCES ${UserTable.tableName}(${UserTable.id})
);
''';

  static const String tableName = "measurements";

  static const String id = "id";
  static const String userId = "user_id";
  static const String measuredAt = "measured_at";

  static const String weight = "weight";
  static const String bodyFat = "body_fat";
  static const String bmi = "bmi";
  static const String muscleMass = "muscle_mass";
  static const String bodyWater = "body_water";
  static const String boneMass = "bone_mass";
  static const String visceralFat = "visceral_fat";
  static const String basalMetabolicRate = "basal_metabolic_rate";

  static Map<String, dynamic> toMap(Measurement measurement) {
    return {
      userId: measurement.userId,
      measuredAt: measurement.measuredAt.toIso8601String(),
      weight: measurement.weight,
      bodyFat: measurement.bodyFat,
      bmi: measurement.bmi,
      muscleMass: measurement.muscleMass,
      bodyWater: measurement.bodyWater,
      boneMass: measurement.boneMass,
      visceralFat: measurement.visceralFat,
      basalMetabolicRate: measurement.basalMetabolicRate,
    };
  }
}