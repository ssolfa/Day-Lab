import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../core/ux_writing.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import 'insight_screen.dart';
import 'result_screen.dart';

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
                    UxText.historyEmpty,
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
              final insights = buildInsights(allTests, moods);
              final hasInsights = insights.isNotEmpty;

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                // header + (insight banner?) + moods
                // header + banner + moods
                itemCount: moods.length + 2, // header + banner/placeholder + moods
                itemBuilder: (context, index) {
                  // 헤더
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(UxText.historyTitle, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text(
                            '${moods.length}${UxText.historyDayCount}',
                            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }

                  // 인사이트 배너 or 안내
                  if (index == 1) {
                    if (hasInsights) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _InsightBanner(
                          insights: insights,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => InsightScreen(insights: insights, allTests: allTests, allMoods: moods)),
                          ),
                        ),
                      );
                    }
                    // 인사이트 아직 없을 때 안내
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.auto_awesome, size: 18, color: AppColors.textSecondary),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '같은 실험을 며칠 더 하면 AI 인사이트가 생겨요',
                                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final moodIndex = index - 2;
                  final mood = moods[moodIndex];
                  final moodDate = DateTime(mood.date.year, mood.date.month, mood.date.day);
                  final dayTests = allTests.where((t) {
                    final td = DateTime(t.date.year, t.date.month, t.date.day);
                    return td == moodDate;
                  }).toList();

                  return _DayHistoryItem(
                    mood: mood,
                    tests: dayTests,
                    isLast: moodIndex == moods.length - 1,
                    showHint: moodIndex == 0, // 첫 번째 카드에만 힌트
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ResultScreen(mood: mood, tests: dayTests)),
                    ),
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

class _InsightBanner extends StatelessWidget {
  final List<InsightItem> insights;
  final VoidCallback onTap;

  const _InsightBanner({required this.insights, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final top = insights.first;
    final winText = top.winner == 'draw'
        ? '${top.choiceA}와 ${top.choiceB}, 비슷해요'
        : '${top.winnerLabel}이(가) 더 좋았어요';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.accentSurface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome, color: AppColors.accent, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        UxText.aiLabel,
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    UxText.insightBanner,
                    style: TextStyle(color: AppColors.accent, fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${top.choiceA} vs ${top.choiceB}: $winText',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.accent, size: 24),
          ],
        ),
      ),
    );
  }
}

class _DayHistoryItem extends StatelessWidget {
  final DailyMood mood;
  final List<Test> tests;
  final bool isLast;
  final bool showHint;
  final VoidCallback? onTap;

  const _DayHistoryItem({
    required this.mood,
    required this.tests,
    required this.isLast,
    this.showHint = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final avg = (mood.mood + mood.productivity + mood.energy + mood.sleep) / 4;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  Expanded(child: Container(width: 1, color: AppColors.border)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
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
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: avg >= 3.5 ? AppColors.accent : AppColors.inactiveBadge,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${avg.toStringAsFixed(1)}점',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.chevron_right, size: 16, color: AppColors.textTertiary),
                        ],
                      ),
                    ],
                  ),
                  if (showHint) ...[
                    const SizedBox(height: 4),
                    Text(
                      '탭해서 상세 보기',
                      style: TextStyle(fontSize: 11, color: AppColors.textTertiary),
                    ),
                  ],
                  const SizedBox(height: 8),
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
          ),
        ],
      ),
    );
  }

  Widget _metric(String label, int value) {
    return Expanded(
      child: Column(
        children: [
          Text('$value', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          Text(label, style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
