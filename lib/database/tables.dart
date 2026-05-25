import 'package:drift/drift.dart';

class Tests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get choiceA => text()();
  TextColumn get choiceB => text()();
  TextColumn get chosen => text()(); // 'A' or 'B'
  DateTimeColumn get date => dateTime()(); // 해당 날짜 (normalized)
  DateTimeColumn get createdAt => dateTime()();
}

class DailyMoods extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime().unique()(); // 하루에 하나
  IntColumn get mood => integer()();
  IntColumn get productivity => integer()();
  IntColumn get energy => integer()();
  IntColumn get sleep => integer()();
  TextColumn get memo => text().nullable()();
}
