import 'package:on_balance/infrastructure/storage/tables/goal_table.dart';
import 'package:on_balance/infrastructure/storage/tables/measurement_table.dart';
import 'package:on_balance/infrastructure/storage/tables/user_table.dart';
import "package:path/path.dart";
import 'package:sqflite/sqflite.dart';

Future<Database> getDatabase() async {
  final path = join(await getDatabasesPath(), 'onBalance.db');
  return openDatabase(
    path,
    onCreate: (db, version) async {
      await db.execute(UserTable.createTable);
      await db.execute(GoalTable.createTable);
      await db.execute(MeasurementTable.createTable);
    },
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 2) {}
    },
    version: 2,
  );
}
