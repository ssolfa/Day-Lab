import 'package:flutter/material.dart';
import '../database/database.dart';
import '../theme/colors.dart';

/// 홈 화면 세로 리스트용 테스트 카드
class TestCard extends StatelessWidget {
  final Test test;
  final VoidCallback? onLongPress;

  const TestCard({
    super.key,
    required this.test,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final chosenLabel = test.chosen == 'A' ? test.choiceA : test.choiceB;

    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${test.choiceA} vs ${test.choiceB}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '오늘의 선택 → $chosenLabel',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                chosenLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
