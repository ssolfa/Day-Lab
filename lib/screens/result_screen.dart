import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:share_plus/share_plus.dart' show Share;
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import 'create_test_screen.dart';

class ResultScreen extends StatelessWidget {
  final Test test;
  const ResultScreen({super.key, required this.test});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('결과 리포트', style: TextStyle(fontWeight: FontWeight.w800))),
      body: StreamBuilder<List<DailyRecord>>(
        stream: db.watchRecordsForTest(test.id),
        builder: (context, snap) {
          final records = snap.data ?? [];
          final aRecords = records.where((r) => r.choice == 'A').toList();
          final bRecords = records.where((r) => r.choice == 'B').toList();

          double metricAvg(List<DailyRecord> list, int Function(DailyRecord) getter) {
            if (list.isEmpty) return 0;
            return list.map(getter).reduce((a, b) => a + b) / list.length;
          }

          final aMood = metricAvg(aRecords, (r) => r.mood);
          final bMood = metricAvg(bRecords, (r) => r.mood);
          final aProd = metricAvg(aRecords, (r) => r.productivity);
          final bProd = metricAvg(bRecords, (r) => r.productivity);
          final aEnergy = metricAvg(aRecords, (r) => r.energy);
          final bEnergy = metricAvg(bRecords, (r) => r.energy);
          final aSleep = metricAvg(aRecords, (r) => r.sleep);
          final bSleep = metricAvg(bRecords, (r) => r.sleep);

          final aTotal = (aMood + aProd + aEnergy + aSleep) / 4;
          final bTotal = (bMood + bProd + bEnergy + bSleep) / 4;

          final winnerLabel = test.winner == 'A'
              ? test.choiceA
              : test.winner == 'B'
                  ? test.choiceB
                  : null;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
            children: [
              // 제목
              Text(
                '${test.choiceA} vs ${test.choiceB} (${test.durationDays}일)',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              Text(
                '${formatShortDate(test.startDate)} ~ ${formatShortDate(test.endDate)}',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),

              // 승리 배지
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: test.winner == 'draw' ? AppColors.surface : AppColors.accent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'WINNER',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                              color: test.winner == 'draw' ? AppColors.textSecondary : AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            test.winner == 'draw'
                                ? '무승부!'
                                : '${test.winner} ($winnerLabel) 승리!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: test.winner == 'draw' ? AppColors.textPrimary : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      test.winner == 'draw' ? Icons.balance : Icons.emoji_events,
                      size: 36,
                      color: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 평균 스코어 카드
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.accentSurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AVERAGE SCORE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: aTotal.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: AppColors.accent,
                            ),
                          ),
                          TextSpan(
                            text: ' vs ${bTotal.toStringAsFixed(1)}',
                            style: const TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 상세 비교 차트
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('실험 상세 비교', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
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
                            _barGroup(0, aMood, bMood),
                            _barGroup(1, aProd, bProd),
                            _barGroup(2, aEnergy, bEnergy),
                            _barGroup(3, aSleep, bSleep),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _legend(AppColors.textPrimary, '${test.choiceA} (A)'),
                        const SizedBox(width: 16),
                        _legend(AppColors.barB, '${test.choiceB} (B)'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 액션 버튼
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final text = '${test.choiceA} vs ${test.choiceB} 결과: '
                        '${test.winner == "draw" ? "무승부" : "$winnerLabel 승리!"} '
                        '(${aTotal.toStringAsFixed(1)} vs ${bTotal.toStringAsFixed(1)}) '
                        '#DayLab';
                    Share.share(text);
                  },
                  icon: const Icon(Icons.share),
                  label: const Text('공유', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => CreateTestScreen(
                          prefillTopic: test.topic,
                          prefillA: test.choiceA,
                          prefillB: test.choiceB,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('재실험', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          );
        },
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
        Container(width: 10, height: 10, color: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}
