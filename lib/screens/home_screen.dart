import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../services/recommendation_service.dart';
import '../widgets/ai_recommendation_card.dart';
import '../widgets/test_card.dart';
import 'create_test_screen.dart';
import 'check_in_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final now = DateTime.now();

    return Scaffold(
      body: StreamBuilder<List<Test>>(
        stream: db.watchActiveTests(),
        builder: (context, snapshot) {
          final tests = snapshot.data ?? [];

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            children: [
              // AI 추천 카드 (첫 번째 active 테스트에 대해)
              if (tests.isNotEmpty)
                _buildAiCard(db, tests.first),
              if (tests.isNotEmpty) const SizedBox(height: 24),

              // 섹션 라벨
              if (tests.isNotEmpty)
                Row(
                  children: [
                    Container(
                      width: 3,
                      height: 18,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '진행 중인 테스트',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              if (tests.isNotEmpty) const SizedBox(height: 12),

              // 테스트 카드 목록
              if (tests.isEmpty)
                _buildEmptyState(context)
              else
                ...tests.map((test) => _buildTestCardWithStream(db, test, now, context)),
            ],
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

  Widget _buildAiCard(AppDatabase db, Test test) {
    return StreamBuilder<List<DailyRecord>>(
      stream: db.watchRecordsForTest(test.id),
      builder: (context, snap) {
        final records = snap.data ?? [];
        final rec = RecommendationService.recommend(test: test, records: records);
        final label = rec.choice == 'A' ? test.choiceA : test.choiceB;
        return AiRecommendationCard(choiceLabel: label, reason: rec.reason);
      },
    );
  }

  Widget _buildTestCardWithStream(AppDatabase db, Test test, DateTime now, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FutureBuilder<DailyRecord?>(
        future: db.getTodayRecord(test.id, now),
        builder: (context, snap) {
          final hasRecord = snap.data != null;
          return TestCard(
            test: test,
            hasRecordToday: hasRecord,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => CheckInScreen(test: test)),
            ),
            onRecord: hasRecord
                ? null
                : () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => CheckInScreen(test: test)),
                    ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 80),
        child: Column(
          children: [
            Icon(Icons.science_outlined, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              '아직 진행 중인 테스트가 없어요',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '+ 버튼을 눌러 첫 번째 실험을 시작하세요',
              style: TextStyle(fontSize: 12, color: Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }
}
