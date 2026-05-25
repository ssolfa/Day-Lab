import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/ux_writing.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import 'create_test_screen.dart';

class InsightItem {
  final String choiceA;
  final String choiceB;
  final int aDays;
  final int bDays;
  final double aMood, aProductivity, aEnergy, aSleep;
  final double bMood, bProductivity, bEnergy, bSleep;

  InsightItem({
    required this.choiceA,
    required this.choiceB,
    required this.aDays,
    required this.bDays,
    required this.aMood,
    required this.aProductivity,
    required this.aEnergy,
    required this.aSleep,
    required this.bMood,
    required this.bProductivity,
    required this.bEnergy,
    required this.bSleep,
  });

  double get aAvg => (aMood + aProductivity + aEnergy + aSleep) / 4;
  double get bAvg => (bMood + bProductivity + bEnergy + bSleep) / 4;
  String get winner => (aAvg - bAvg).abs() < 0.2 ? 'draw' : (aAvg > bAvg ? 'A' : 'B');
  String get winnerLabel => winner == 'A' ? choiceA : winner == 'B' ? choiceB : '';
}

/// 테스트 + 무드 데이터로 인사이트 계산
List<InsightItem> buildInsights(List<Test> tests, List<DailyMood> moods) {
  // 날짜별 무드 맵
  final moodMap = <String, DailyMood>{};
  for (final m in moods) {
    final key = '${m.date.year}-${m.date.month}-${m.date.day}';
    moodMap[key] = m;
  }

  // A/B 조합별 그룹핑
  final groups = <String, List<(Test, DailyMood)>>{};
  for (final t in tests) {
    final key = '${t.choiceA}||${t.choiceB}';
    final dateKey = '${t.date.year}-${t.date.month}-${t.date.day}';
    final mood = moodMap[dateKey];
    if (mood != null) {
      groups.putIfAbsent(key, () => []).add((t, mood));
    }
  }

  final results = <InsightItem>[];
  for (final entry in groups.entries) {
    final pairs = entry.value;
    final aPairs = pairs.where((p) => p.$1.chosen == 'A').toList();
    final bPairs = pairs.where((p) => p.$1.chosen == 'B').toList();

    // 양쪽 다 최소 2일 이상 데이터 있어야 의미 있음
    if (aPairs.length < 2 || bPairs.length < 2) continue;

    double avg(List<(Test, DailyMood)> list, int Function(DailyMood) getter) {
      return list.map((p) => getter(p.$2)).reduce((a, b) => a + b) / list.length;
    }

    results.add(InsightItem(
      choiceA: pairs.first.$1.choiceA,
      choiceB: pairs.first.$1.choiceB,
      aDays: aPairs.length,
      bDays: bPairs.length,
      aMood: avg(aPairs, (m) => m.mood),
      aProductivity: avg(aPairs, (m) => m.productivity),
      aEnergy: avg(aPairs, (m) => m.energy),
      aSleep: avg(aPairs, (m) => m.sleep),
      bMood: avg(bPairs, (m) => m.mood),
      bProductivity: avg(bPairs, (m) => m.productivity),
      bEnergy: avg(bPairs, (m) => m.energy),
      bSleep: avg(bPairs, (m) => m.sleep),
    ));
  }

  // 데이터 많은 순 정렬
  results.sort((a, b) => (b.aDays + b.bDays).compareTo(a.aDays + a.bDays));
  return results;
}

class InsightScreen extends StatelessWidget {
  final List<InsightItem> insights;
  const InsightScreen({super.key, required this.insights});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(UxText.insightTitle, style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: insights.isEmpty
          ? Center(
              child: Text(
                UxText.insightEmpty,
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              itemCount: insights.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, i) => _InsightCard(item: insights[i]),
            ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final InsightItem item;
  const _InsightCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final diff = (item.aAvg - item.bAvg).abs();
    final isDraw = item.winner == 'draw';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 제목
          Text(
            '${item.choiceA} vs ${item.choiceB}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            '${item.choiceA} ${item.aDays}${UxText.insightDays} · ${item.choiceB} ${item.bDays}${UxText.insightDays}',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),

          // 승자 뱃지
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDraw ? AppColors.surface : AppColors.accent,
              borderRadius: BorderRadius.circular(8),
              border: isDraw ? Border.all(color: AppColors.border) : null,
            ),
            child: Text(
              isDraw
                  ? '${item.choiceA}와 ${item.choiceB}, ${UxText.insightSimilar}'
                  : '${item.winnerLabel}이(가) +${diff.toStringAsFixed(1)}점 ${UxText.insightBetter}',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),

          // 비교 차트
          SizedBox(
            height: 180,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 5,
                barTouchData: BarTouchData(enabled: false),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const labels = ['기분', '생산성', '에너지', '수면'];
                        if (value.toInt() >= 0 && value.toInt() < labels.length) {
                          return Text(labels[value.toInt()], style: const TextStyle(fontSize: 10));
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barGroups: [
                  _barGroup(0, item.aMood, item.bMood),
                  _barGroup(1, item.aProductivity, item.bProductivity),
                  _barGroup(2, item.aEnergy, item.bEnergy),
                  _barGroup(3, item.aSleep, item.bSleep),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 범례
          Row(
            children: [
              _legend(AppColors.textPrimary, item.choiceA),
              const SizedBox(width: 16),
              _legend(AppColors.barB, item.choiceB),
            ],
          ),
          const SizedBox(height: 14),

          // 재실험
          SizedBox(
            width: double.infinity,
            height: 40,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CreateTestScreen(
                      prefillA: item.choiceA,
                      prefillB: item.choiceB,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('오늘도 실험하기', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _barGroup(int x, double aVal, double bVal) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(toY: aVal, color: AppColors.textPrimary, width: 14, borderRadius: BorderRadius.circular(2)),
        BarChartRodData(toY: bVal, color: AppColors.barB, width: 14, borderRadius: BorderRadius.circular(2)),
      ],
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
