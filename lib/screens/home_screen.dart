import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import '../widgets/ai_recommendation_card.dart';
import '../widgets/test_card.dart';
import 'create_test_screen.dart';
import 'check_in_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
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
                  // AI 추천 배너 (무드 데이터 있을 때만)
                  StreamBuilder<List<DailyMood>>(
                    stream: db.watchAllMoods(),
                    builder: (context, moodsSnap) {
                      final moods = moodsSnap.data ?? [];
                      if (moods.length < 3) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _buildAiCard(moods),
                      );
                    },
                  ),

                  // 섹션 헤더
                  Row(
                    children: [
                      Container(width: 3, height: 18, color: Theme.of(context).colorScheme.onSurface),
                      const SizedBox(width: 8),
                      const Text(
                        '어떤 선택이 당신의 하루를 바꿀까요?',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 가로 스크롤 테스트 카드
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: tests.length + 1, // +1 for 추가 카드
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        if (i == tests.length) return _buildAddCard(context);
                        return TestCard(
                          test: tests[i],
                          onLongPress: () => _showDeleteDialog(context, db, tests[i]),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 28),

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
                        hasMood ? '오늘의 기록 완료!' : '오늘 하루 기록하기',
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
  }

  Widget _buildAiCard(List<DailyMood> moods) {
    final recent = moods.take(7).toList();
    final avgMood = recent.map((m) => m.mood).reduce((a, b) => a + b) / recent.length;
    String reason;
    if (avgMood >= 4) {
      reason = '최근 기분이 좋아요! 이 루틴을 유지해보세요';
    } else if (avgMood >= 3) {
      reason = '나쁘지 않아요. 새로운 선택을 시도해볼까요?';
    } else {
      reason = '컨디션이 좋지 않았어요. 오늘은 다르게 해볼까요?';
    }
    return AiRecommendationCard(
      choiceLabel: '기분 ${avgMood.toStringAsFixed(1)}점',
      reason: reason,
    );
  }

  Widget _buildAddCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CreateTestScreen()),
      ),
      child: Container(
        width: 110,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 28, color: AppColors.textSecondary),
            const SizedBox(height: 4),
            Text(
              '새 테스트',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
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
                '테스트 하시겠어요?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '탭해서 오늘의 첫 실험을 시작하세요',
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
        title: const Text('삭제'),
        content: Text('"${test.choiceA} vs ${test.choiceB}" 테스트를 삭제할까요?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('취소')),
          TextButton(
            onPressed: () {
              db.deleteTest(test.id);
              Navigator.pop(ctx);
            },
            child: const Text('삭제', style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}
