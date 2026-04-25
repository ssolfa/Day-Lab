import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Tests, DailyRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // ── Tests 쿼리 ──

  Stream<List<Test>> watchActiveTests() {
    return (select(tests)..where((t) => t.status.equals('active'))).watch();
  }

  Stream<List<Test>> watchCompletedTests() {
    return (select(tests)
          ..where((t) => t.status.equals('completed'))
          ..orderBy([(t) => OrderingTerm.desc(t.endDate)]))
        .watch();
  }

  Future<int> insertTest(TestsCompanion entry) {
    return into(tests).insert(entry);
  }

  Future<void> completeTest(int testId, String winner) {
    return (update(tests)..where((t) => t.id.equals(testId)))
        .write(TestsCompanion(status: const Value('completed'), winner: Value(winner)));
  }

  Future<int> deleteTestAndRecords(int testId) async {
    await (delete(dailyRecords)..where((r) => r.testId.equals(testId))).go();
    return (delete(tests)..where((t) => t.id.equals(testId))).go();
  }

  // ── DailyRecords 쿼리 ──

  Future<DailyRecord?> getTodayRecord(int testId, DateTime today) {
    final start = DateTime(today.year, today.month, today.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyRecords)
          ..where((r) =>
              r.testId.equals(testId) &
              r.date.isBiggerOrEqualValue(start) &
              r.date.isSmallerThanValue(end)))
        .getSingleOrNull();
  }

  Stream<List<DailyRecord>> watchRecordsForTest(int testId) {
    return (select(dailyRecords)..where((r) => r.testId.equals(testId))).watch();
  }

  Future<int> insertRecord(DailyRecordsCompanion entry) {
    return into(dailyRecords).insert(entry);
  }

  Future<void> deleteAllData() async {
    await delete(dailyRecords).go();
    await delete(tests).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'daylab.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
