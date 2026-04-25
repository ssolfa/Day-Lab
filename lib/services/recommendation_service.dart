import 'dart:math';
import '../database/database.dart';

class RecommendationResult {
  final String choice; // "A" or "B"
  final String reason;

  const RecommendationResult({required this.choice, required this.reason});
}

class RecommendationService {
  /// 데이터 4건 미만 = 랜덤, 4건 이상 = 평균 점수 비교
  static RecommendationResult recommend({
    required Test test,
    required List<DailyRecord> records,
  }) {
    final aRecords = records.where((r) => r.choice == 'A').toList();
    final bRecords = records.where((r) => r.choice == 'B').toList();

    if (aRecords.length + bRecords.length < 4) {
      final pick = Random().nextBool() ? 'A' : 'B';
      final label = pick == 'A' ? test.choiceA : test.choiceB;
      return RecommendationResult(
        choice: pick,
        reason: '아직 데이터가 부족해요. 오늘은 $label 추천!',
      );
    }

    final aAvg = _totalAvg(aRecords);
    final bAvg = _totalAvg(bRecords);

    if ((aAvg - bAvg).abs() < 0.1) {
      return const RecommendationResult(
        choice: 'A',
        reason: '두 선택지 점수가 비슷해요. 마음 가는 대로!',
      );
    }

    final winner = aAvg >= bAvg ? 'A' : 'B';
    final label = winner == 'A' ? test.choiceA : test.choiceB;
    final winAvg = winner == 'A' ? aAvg : bAvg;
    final loseAvg = winner == 'A' ? bAvg : aAvg;

    return RecommendationResult(
      choice: winner,
      reason: '$label 평균 ${winAvg.toStringAsFixed(1)} vs ${loseAvg.toStringAsFixed(1)} → 오늘은 $label 추천!',
    );
  }

  static double _totalAvg(List<DailyRecord> records) {
    if (records.isEmpty) return 0;
    final sum = records.fold<double>(0, (acc, r) {
      return acc + (r.mood + r.productivity + r.energy + r.sleep) / 4;
    });
    return sum / records.length;
  }
}
