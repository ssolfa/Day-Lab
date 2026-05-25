import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();

    return Scaffold(
      body: StreamBuilder<List<DailyMood>>(
        stream: db.watchAllMoods(),
        builder: (context, moodSnap) {
          final moods = moodSnap.data ?? [];

          if (moods.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    '아직 기록이 없어요',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.grey[400]),
                  ),
                ],
              ),
            );
          }

          return StreamBuilder<List<Test>>(
            stream: db.watchAllTests(),
            builder: (context, testSnap) {
              final allTests = testSnap.data ?? [];

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                itemCount: moods.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.accentSurface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.history, color: Colors.white, size: 28),
                          ),
                          const SizedBox(height: 12),
                          const Text('히스토리', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text(
                            '${moods.length}일의 기록',
                            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }

                  final mood = moods[index - 1];
                  final moodDate = DateTime(mood.date.year, mood.date.month, mood.date.day);
                  final dayTests = allTests.where((t) {
                    final td = DateTime(t.date.year, t.date.month, t.date.day);
                    return td == moodDate;
                  }).toList();

                  return _DayHistoryItem(
                    mood: mood,
                    tests: dayTests,
                    isLast: index == moods.length,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _DayHistoryItem extends StatelessWidget {
  final DailyMood mood;
  final List<Test> tests;
  final bool isLast;

  const _DayHistoryItem({
    required this.mood,
    required this.tests,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final avg = (mood.mood + mood.productivity + mood.energy + mood.sleep) / 4;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 타임라인 도트 + 선
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: avg >= 3.5 ? AppColors.accent : AppColors.textSecondary,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 1, color: AppColors.border),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // 카드
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatKoreanDate(mood.date),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: avg >= 3.5 ? AppColors.accent : AppColors.inactiveBadge,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${avg.toStringAsFixed(1)}점',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // 무드 지표
                  Row(
                    children: [
                      _metric('기분', mood.mood),
                      _metric('생산성', mood.productivity),
                      _metric('에너지', mood.energy),
                      _metric('수면', mood.sleep),
                    ],
                  ),
                  if (tests.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: tests.map((t) {
                        final label = t.chosen == 'A' ? t.choiceA : t.choiceB;
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            '${t.choiceA} vs ${t.choiceB} → $label',
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                  if (mood.memo != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      mood.memo!,
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _metric(String label, int value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
