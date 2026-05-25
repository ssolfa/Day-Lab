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

/// 커스텀 지표 정의
class CustomMetrics extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()(); // 지표 이름 (예: "창의력")
  TextColumn get icon => text().withDefault(const Constant('star'))(); // 아이콘 이름
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// 커스텀 지표 일별 값
class CustomMetricValues extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get metricId => integer().references(CustomMetrics, #id)();
  DateTimeColumn get date => dateTime()();
  IntColumn get value => integer()(); // 1~5
}

/// 즐겨찾기 테스트 (자주 쓰는 A/B 조합)
class FavoriteTests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get choiceA => text()();
  TextColumn get choiceB => text()();
  DateTimeColumn get createdAt => dateTime()();
}
