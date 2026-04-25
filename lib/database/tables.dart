import 'package:drift/drift.dart';

class Tests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get topic => text()();
  TextColumn get choiceA => text()();
  TextColumn get choiceB => text()();
  IntColumn get durationDays => integer()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get winner => text().nullable()();
}

class DailyRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get testId => integer().references(Tests, #id)();
  DateTimeColumn get date => dateTime()();
  TextColumn get choice => text()();
  IntColumn get mood => integer()();
  IntColumn get productivity => integer()();
  IntColumn get energy => integer()();
  IntColumn get sleep => integer()();
  TextColumn get memo => text().nullable()();
}
