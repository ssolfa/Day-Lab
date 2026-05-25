import 'package:flutter/material.dart';
import '../database/database.dart';
import '../theme/colors.dart';

/// 홈 화면 가로 스크롤용 테스트 카드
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
        width: 170,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${test.choiceA} vs ${test.choiceB}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '→ $chosenLabel',
                style: TextStyle(
                  fontSize: 11,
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
