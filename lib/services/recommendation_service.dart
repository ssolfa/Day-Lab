import '../database/database.dart';

class RecommendationResult {
  final String choiceLabel;
  final String reason;

  const RecommendationResult({required this.choiceLabel, required this.reason});
}

class RecommendationService {
  /// 최근 무드 데이터 기반 추천
  static RecommendationResult recommend({
    required List<DailyMood> moods,
  }) {
    if (moods.length < 3) {
      return const RecommendationResult(
        choiceLabel: '데이터 수집 중',
        reason: '아직 데이터가 부족해요. 며칠 더 기록해보세요!',
      );
    }

    final recent = moods.take(7).toList();
    final avgMood = recent.map((m) => m.mood).reduce((a, b) => a + b) / recent.length;
    final avgEnergy = recent.map((m) => m.energy).reduce((a, b) => a + b) / recent.length;

    if (avgMood >= 4 && avgEnergy >= 4) {
      return const RecommendationResult(
        choiceLabel: '좋은 흐름!',
        reason: '최근 기분과 에너지가 높아요. 이 루틴을 유지해보세요',
      );
    } else if (avgMood >= 3) {
      return RecommendationResult(
        choiceLabel: '나쁘지 않아요',
        reason: '기분 ${avgMood.toStringAsFixed(1)}점. 새로운 선택을 시도해볼까요?',
      );
    } else {
      return RecommendationResult(
        choiceLabel: '변화가 필요해요',
        reason: '최근 컨디션이 좋지 않았어요. 오늘은 다르게 해볼까요?',
      );
    }
  }
}
