import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../core/ux_writing.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import '../widgets/ai_recommendation_card.dart';
import '../widgets/test_card.dart';
import 'create_test_screen.dart';
import 'check_in_screen.dart';
import 'insight_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();

    return ValueListenableBuilder<int>(
      valueListenable: dateChangeNotifier,
      builder: (context, _, __) {
        final today = debugToday;

        return Scaffold(
          body: StreamBuilder<List<Test>>(
            stream: db.watchTestsForDate(today),
        builder: (context, snapshot) {
          final tests = snapshot.data ?? [];

          if (tests.isEmpty) return _buildEmptyState(context);

          return StreamBuilder<DailyMood?>(
            stream: db.watchMoodForDate(today),
            builder: (context, moodSnap) {
              final hasMood = moodSnap.data != null;

              return ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                children: [
                  // 인사이트 프로모 or AI 배너
                  StreamBuilder<List<DailyMood>>(
                    stream: db.watchAllMoods(),
                    builder: (context, moodsSnap) {
                      final moods = moodsSnap.data ?? [];
                      if (moods.length < 3) return const SizedBox.shrink();

                      return StreamBuilder<List<Test>>(
                        stream: db.watchAllTests(),
                        builder: (context, allTestsSnap) {
                          final allTests = allTestsSnap.data ?? [];
                          final insights = buildInsights(allTests, moods);

                          if (insights.isNotEmpty) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: _buildInsightPromo(context, insights, allTests, moods),
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: _buildAiCard(moods),
                          );
                        },
                      );
                    },
                  ),

                  // 섹션 헤더
                  Row(
                    children: [
                      Container(width: 3, height: 18, color: Theme.of(context).colorScheme.onSurface),
                      const SizedBox(width: 8),
                      const Text(
                        UxText.homeSectionHeader,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 테스트 카드 세로 리스트
                  ...tests.map((test) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: TestCard(
                      test: test,
                      onLongPress: () => _showDeleteDialog(context, db, test),
                    ),
                  )),
                  const SizedBox(height: 16),

                  // 즐겨찾기 바로 생성
                  StreamBuilder<List<FavoriteTest>>(
                    stream: db.watchFavorites(),
                    builder: (context, favSnap) {
                      final favs = favSnap.data ?? [];
                      if (favs.isEmpty) return const SizedBox.shrink();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '자주 하는 실험',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textSecondary, letterSpacing: 1),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 40,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: favs.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final f = favs[i];
                                return GestureDetector(
                                  onTap: () => _quickCreateFromFavorite(context, db, f),
                                  onLongPress: () => _showDeleteFavoriteDialog(context, db, f),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: AppColors.border),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.add, size: 14, color: AppColors.textSecondary),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${f.choiceA} vs ${f.choiceB}',
                                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    },
                  ),

                  // 기록하기 버튼
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: hasMood
                          ? null
                          : () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const CheckInScreen()),
                              ),
                      icon: Icon(hasMood ? Icons.check_circle : Icons.edit_note),
                      label: Text(
                        hasMood ? UxText.homeRecordDone : UxText.homeRecordButton,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CreateTestScreen()),
              );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  Widget _buildAiCard(List<DailyMood> moods) {
    final recent = moods.take(7).toList();
    final avgMood = recent.map((m) => m.mood).reduce((a, b) => a + b) / recent.length;
    String reason;
    if (avgMood >= 4) {
      reason = UxText.aiGood;
    } else if (avgMood >= 3) {
      reason = UxText.aiNeutral;
    } else {
      reason = UxText.aiBad;
    }
    return AiRecommendationCard(
      choiceLabel: '기분 ${avgMood.toStringAsFixed(1)}점',
      reason: reason,
    );
  }

  Widget _buildInsightPromo(BuildContext context, List<InsightItem> insights, List<Test> allTests, List<DailyMood> allMoods) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => InsightScreen(insights: insights, allTests: allTests, allMoods: allMoods)),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.accentSurface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(Icons.auto_awesome, color: AppColors.accent, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    UxText.insightHomeBanner,
                    style: TextStyle(color: AppColors.accent, fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    UxText.insightHomeBannerSub,
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.accent, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CreateTestScreen()),
        ),
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.science_outlined, size: 64, color: Colors.grey[300]),
              const SizedBox(height: 16),
              Text(
                UxText.homeEmpty,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                UxText.homeEmptySub,
                style: TextStyle(fontSize: 13, color: Colors.grey[400]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, AppDatabase db, Test test) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(UxText.delete),
        content: Text(UxText.deleteTestConfirm(test.choiceA, test.choiceB)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(UxText.cancel)),
          TextButton(
            onPressed: () {
              db.deleteTest(test.id);
              Navigator.pop(ctx);
            },
            child: const Text(UxText.delete, style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }

  void _quickCreateFromFavorite(BuildContext context, AppDatabase db, FavoriteTest fav) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CreateTestScreen(prefillA: fav.choiceA, prefillB: fav.choiceB),
      ),
    );
  }

  void _showDeleteFavoriteDialog(BuildContext context, AppDatabase db, FavoriteTest fav) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(UxText.delete),
        content: Text('"${fav.choiceA} vs ${fav.choiceB}" 즐겨찾기를 삭제할까요?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(UxText.cancel)),
          TextButton(
            onPressed: () {
              db.deleteFavorite(fav.id);
              Navigator.pop(ctx);
            },
            child: const Text(UxText.delete, style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}
