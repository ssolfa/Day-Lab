import 'package:flutter/foundation.dart';

/// 날짜 변경 알림용 notifier (UI 리빌드 트리거)
final dateChangeNotifier = ValueNotifier<int>(0);

/// 디버그용 날짜 오버라이드
DateTime? _debugDateOverride;

/// 현재 시각 (디버그 모드에서는 오버라이드 가능)
DateTime get debugNow => _debugDateOverride ?? DateTime.now();

/// 오늘 날짜 (시간 제거, normalized)
DateTime get debugToday {
  final now = debugNow;
  return DateTime(now.year, now.month, now.day);
}

/// 디버그: 하루 앞으로 이동
void debugAdvanceDay() {
  final current = _debugDateOverride ?? DateTime.now();
  _debugDateOverride = current.add(const Duration(days: 1));
  dateChangeNotifier.value++;
}

/// 디버그: 실제 날짜로 리셋
void debugResetDate() {
  _debugDateOverride = null;
  dateChangeNotifier.value++;
}

/// 디버그: 현재 오버라이드 날짜 (표시용)
String get debugDateLabel {
  if (_debugDateOverride == null) return '실제 시간';
  final d = _debugDateOverride!;
  return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

/// 날짜를 M/d 형식으로 포맷
String formatShortDate(DateTime date) {
  return '${date.month}/${date.day}';
}

/// 날짜를 M월 d일 형식으로 포맷
String formatKoreanDate(DateTime date) {
  return '${date.month}월 ${date.day}일';
}
