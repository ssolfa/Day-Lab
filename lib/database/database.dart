import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Tests, DailyMoods, CustomMetrics, CustomMetricValues, FavoriteTests])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.deleteTable('daily_records');
            await m.deleteTable('tests');
            await m.createAll();
          }
          if (from < 3) {
            await m.createTable(customMetrics);
            await m.createTable(customMetricValues);
            await m.createTable(favoriteTests);
          }
        },
      );

  // ── Tests ──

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

  Stream<List<Test>> watchAllTests() {
    return (select(tests)..orderBy([(t) => OrderingTerm.desc(t.date)])).watch();
  }

  Future<int> insertTest(TestsCompanion entry) => into(tests).insert(entry);

  Future<int> deleteTest(int testId) =>
      (delete(tests)..where((t) => t.id.equals(testId))).go();

  // ── DailyMoods ──

  Future<DailyMood?> getMoodForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyMoods)
          ..where((m) =>
              m.date.isBiggerOrEqualValue(start) &
              m.date.isSmallerThanValue(end)))
        .getSingleOrNull();
  }

  Stream<DailyMood?> watchMoodForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyMoods)
          ..where((m) =>
              m.date.isBiggerOrEqualValue(start) &
              m.date.isSmallerThanValue(end)))
        .watchSingleOrNull();
  }

  Stream<List<DailyMood>> watchAllMoods() {
    return (select(dailyMoods)..orderBy([(m) => OrderingTerm.desc(m.date)])).watch();
  }

  Future<int> insertMood(DailyMoodsCompanion entry) => into(dailyMoods).insert(entry);

  // ── CustomMetrics ──

  Stream<List<CustomMetric>> watchCustomMetrics() {
    return (select(customMetrics)..orderBy([(m) => OrderingTerm.asc(m.sortOrder)])).watch();
  }

  Future<List<CustomMetric>> getCustomMetrics() {
    return (select(customMetrics)..orderBy([(m) => OrderingTerm.asc(m.sortOrder)])).get();
  }

  Future<int> insertCustomMetric(CustomMetricsCompanion entry) =>
      into(customMetrics).insert(entry);

  Future<int> deleteCustomMetric(int metricId) async {
    await (delete(customMetricValues)..where((v) => v.metricId.equals(metricId))).go();
    return (delete(customMetrics)..where((m) => m.id.equals(metricId))).go();
  }

  // ── CustomMetricValues ──

  Future<List<CustomMetricValue>> getCustomValuesForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(customMetricValues)
          ..where((v) =>
              v.date.isBiggerOrEqualValue(start) &
              v.date.isSmallerThanValue(end)))
        .get();
  }

  Stream<List<CustomMetricValue>> watchCustomValuesForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(customMetricValues)
          ..where((v) =>
              v.date.isBiggerOrEqualValue(start) &
              v.date.isSmallerThanValue(end)))
        .watch();
  }

  Future<List<CustomMetricValue>> getAllCustomValues() =>
      select(customMetricValues).get();

  Future<int> insertCustomValue(CustomMetricValuesCompanion entry) =>
      into(customMetricValues).insert(entry);

  // ── FavoriteTests ──

  Stream<List<FavoriteTest>> watchFavorites() {
    return (select(favoriteTests)..orderBy([(f) => OrderingTerm.desc(f.createdAt)])).watch();
  }

  Future<int> insertFavorite(FavoriteTestsCompanion entry) =>
      into(favoriteTests).insert(entry);

  Future<int> deleteFavorite(int id) =>
      (delete(favoriteTests)..where((f) => f.id.equals(id))).go();

  /// 전체 데이터 삭제
  Future<void> deleteAllData() async {
    await delete(customMetricValues).go();
    await delete(customMetrics).go();
    await delete(favoriteTests).go();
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
