import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import '../widgets/metric_slider.dart';

class CheckInScreen extends StatefulWidget {
  final Test test;
  const CheckInScreen({super.key, required this.test});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  String _choice = 'A';
  int _mood = 3;
  int _productivity = 3;
  int _energy = 3;
  int _sleep = 3;
  final _memoCtrl = TextEditingController();

  @override
  void dispose() {
    _memoCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final db = context.read<AppDatabase>();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    await db.insertRecord(DailyRecordsCompanion(
      testId: Value(widget.test.id),
      date: Value(today),
      choice: Value(_choice),
      mood: Value(_mood),
      productivity: Value(_productivity),
      energy: Value(_energy),
      sleep: Value(_sleep),
      memo: Value(_memoCtrl.text.trim().isEmpty ? null : _memoCtrl.text.trim()),
    ));

    // 마지막 날이면 테스트 완료
    final day = dayNumber(widget.test.startDate);
    if (day >= widget.test.durationDays) {
      final records = await db.watchRecordsForTest(widget.test.id).first;
      final winner = _calcWinner(records);
      await db.completeTest(widget.test.id, winner);
    }

    if (mounted) Navigator.of(context).pop();
  }

  String _calcWinner(List<DailyRecord> records) {
    double avg(String choice) {
      final filtered = records.where((r) => r.choice == choice).toList();
      if (filtered.isEmpty) return 0;
      final sum = filtered.fold<double>(0, (a, r) => a + (r.mood + r.productivity + r.energy + r.sleep) / 4);
      return sum / filtered.length;
    }

    final aAvg = avg('A');
    final bAvg = avg('B');
    if ((aAvg - bAvg).abs() < 0.1) return 'draw';
    return aAvg > bAvg ? 'A' : 'B';
  }

  @override
  Widget build(BuildContext context) {
    final day = dayNumber(widget.test.startDate);
    final total = widget.test.durationDays;
    final choiceALabel = widget.test.choiceA;
    final choiceBLabel = widget.test.choiceB;

    return Scaffold(
      appBar: AppBar(title: const Text('오늘의 기록', style: TextStyle(fontWeight: FontWeight.w800))),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: [
            // 테스트 정보 카드
            Container(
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
                    '$choiceALabel vs $choiceBLabel · Day $day/$total',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '어떤 선택이 당신의 하루를 바꿀까요?',
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  // A/B 선택
                  Row(
                    children: [
                      _choiceChip('A', choiceALabel),
                      const SizedBox(width: 8),
                      _choiceChip('B', choiceBLabel),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // 슬라이더들
            MetricSlider(
              icon: Icons.mood,
              label: 'Mood',
              value: _mood,
              onChanged: (v) => setState(() => _mood = v),
            ),
            const SizedBox(height: 20),
            MetricSlider(
              icon: Icons.bolt,
              label: 'Productivity',
              value: _productivity,
              onChanged: (v) => setState(() => _productivity = v),
            ),
            const SizedBox(height: 20),
            MetricSlider(
              icon: Icons.battery_charging_full,
              label: 'Energy',
              value: _energy,
              onChanged: (v) => setState(() => _energy = v),
            ),
            const SizedBox(height: 20),
            MetricSlider(
              icon: Icons.bedtime,
              label: 'Sleep',
              value: _sleep,
              onChanged: (v) => setState(() => _sleep = v),
            ),
            const SizedBox(height: 28),

            // 메모
            const Text('NOTES', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            TextField(
              controller: _memoCtrl,
              maxLines: 3,
              decoration: const InputDecoration(hintText: '한 줄 메모 (선택)'),
            ),
            const SizedBox(height: 32),

            // CTA
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text(
                  '기록 완료',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _choiceChip(String value, String label) {
    final selected = _choice == value;
    return GestureDetector(
      onTap: () => setState(() => _choice = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.textPrimary,
            width: selected ? 2 : 1,
          ),
        ),
        child: Text(
          '$value ($label)',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.textPrimary : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
