/// D-day 계산 (남은 일수)
int daysRemaining(DateTime endDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final end = DateTime(endDate.year, endDate.month, endDate.day);
  return end.difference(today).inDays;
}

/// 테스트 진행일 (1-based)
int dayNumber(DateTime startDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final start = DateTime(startDate.year, startDate.month, startDate.day);
  return today.difference(start).inDays + 1;
}

/// 날짜를 M/d 형식으로 포맷
String formatShortDate(DateTime date) {
  return '${date.month}/${date.day}';
}
