import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import 'result_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();

    return Scaffold(
      body: StreamBuilder<List<Test>>(
        stream: db.watchCompletedTests(),
        builder: (context, snapshot) {
          final tests = snapshot.data ?? [];

          if (tests.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    '완료된 테스트가 없어요',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.grey[400]),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            itemCount: tests.length + 1,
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
                        child: Icon(Icons.history, color: Colors.white, size: 28),
                      ),
                      const SizedBox(height: 12),
                      const Text('지난 배틀 기록', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(
                        '내가 참여한 모든 결정들',
                        style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                );
              }

              final test = tests[index - 1];
              return _TimelineItem(
                test: test,
                isLast: index == tests.length,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ResultScreen(test: test)),
                ),
                onLongPress: () => _showDeleteDialog(context, db, test),
              );
            },
          );
        },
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
              db.deleteTestAndRecords(test.id);
              Navigator.pop(ctx);
            },
            child: const Text('삭제', style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Test test;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _TimelineItem({
    required this.test,
    required this.isLast,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final isWinner = test.winner != null && test.winner != 'draw';
    final winnerText = test.winner == 'A'
        ? 'A 승리'
        : test.winner == 'B'
            ? 'B 승리'
            : '무승부';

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
                    color: isWinner ? AppColors.textPrimary : AppColors.barB,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      color: AppColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // 카드
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              onLongPress: onLongPress,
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
                          '${formatShortDate(test.startDate)} ~ ${formatShortDate(test.endDate)}',
                          style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: isWinner ? AppColors.accent : AppColors.inactiveBadge,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            winnerText,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: isWinner ? AppColors.textPrimary : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${test.choiceA} vs ${test.choiceB}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
