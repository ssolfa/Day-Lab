import 'package:flutter/material.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';

class TestCard extends StatelessWidget {
  final Test test;
  final bool hasRecordToday;
  final VoidCallback onTap;
  final VoidCallback? onRecord;

  const TestCard({
    super.key,
    required this.test,
    required this.hasRecordToday,
    required this.onTap,
    this.onRecord,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = daysRemaining(test.endDate);
    final day = dayNumber(test.startDate);
    final total = test.durationDays;
    final progress = (day / total).clamp(0.0, 1.0);

    return GestureDetector(
      onTap: onTap,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accentSurface,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'D-$remaining',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      hasRecordToday ? Icons.check_circle : Icons.pending,
                      size: 14,
                      color: hasRecordToday ? Colors.green : AppColors.danger,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      hasRecordToday ? '기록 완료' : '기록 미완료',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: hasRecordToday ? Colors.green : AppColors.danger,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${test.choiceA} vs ${test.choiceB}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Day $day/$total · 데이터 수집 ${(progress * 100).toInt()}% 완료',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            if (!hasRecordToday && onRecord != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onRecord,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    '지금 기록하기',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
