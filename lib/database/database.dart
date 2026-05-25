import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Tests, DailyMoods])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            // v1 → v2: 완전히 새 스키마로 전환
            // 기존 데이터는 호환 불가 (구조가 완전히 다름)
            await m.deleteTable('daily_records');
            await m.deleteTable('tests');
            await m.createAll();
          }
        },
      );

  // ── Tests 쿼리 ──

  /// 특정 날짜의 테스트 목록 (실시간)
  Stream<List<Test>> watchTestsForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(tests)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(start) &
              t.date.isSmallerThanValue(end))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// 모든 테스트 (히스토리용, 날짜 내림차순)
  Stream<List<Test>> watchAllTests() {
    return (select(tests)
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  Future<int> insertTest(TestsCompanion entry) {
    return into(tests).insert(entry);
  }

  Future<int> deleteTest(int testId) {
    return (delete(tests)..where((t) => t.id.equals(testId))).go();
  }

  // ── DailyMoods 쿼리 ──

  /// 특정 날짜의 무드 기록
  Future<DailyMood?> getMoodForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyMoods)
          ..where((m) =>
              m.date.isBiggerOrEqualValue(start) &
              m.date.isSmallerThanValue(end)))
        .getSingleOrNull();
  }

  /// 특정 날짜의 무드 기록 (실시간)
  Stream<DailyMood?> watchMoodForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyMoods)
          ..where((m) =>
              m.date.isBiggerOrEqualValue(start) &
              m.date.isSmallerThanValue(end)))
        .watchSingleOrNull();
  }

  /// 모든 무드 기록 (히스토리용, 날짜 내림차순)
  Stream<List<DailyMood>> watchAllMoods() {
    return (select(dailyMoods)
          ..orderBy([(m) => OrderingTerm.desc(m.date)]))
        .watch();
  }

  Future<int> insertMood(DailyMoodsCompanion entry) {
    return into(dailyMoods).insert(entry);
  }

  /// 전체 데이터 삭제
  Future<void> deleteAllData() async {
    await delete(dailyMoods).go();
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
