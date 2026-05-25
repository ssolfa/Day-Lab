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
    final otherLabel = test.chosen == 'A' ? test.choiceB : test.choiceA;

    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${test.choiceA} vs ${test.choiceB}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                // 선택한 것
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      chosenLabel,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // 선택 안 한 것
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      otherLabel,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textTertiary),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
