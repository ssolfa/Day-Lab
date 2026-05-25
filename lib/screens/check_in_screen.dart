import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import '../widgets/metric_slider.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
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
    final today = debugToday;

    await db.insertMood(DailyMoodsCompanion(
      date: Value(today),
      mood: Value(_mood),
      productivity: Value(_productivity),
      energy: Value(_energy),
      sleep: Value(_sleep),
      memo: Value(_memoCtrl.text.trim().isEmpty ? null : _memoCtrl.text.trim()),
    ));

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('오늘의 기록이 완료되었어요!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final today = debugToday;

    return Scaffold(
      appBar: AppBar(
        title: const Text('오늘의 기록', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: [
            // 오늘의 테스트 카드 (가로 스크롤)
            StreamBuilder<List<Test>>(
              stream: db.watchTestsForDate(today),
              builder: (context, snap) {
                final tests = snap.data ?? [];
                if (tests.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 20),
                    child: Text(
                      '오늘 만든 테스트가 없어요',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '오늘의 선택',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textSecondary,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 72,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: tests.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, i) {
                          final t = tests[i];
                          final chosenLabel = t.chosen == 'A' ? t.choiceA : t.choiceB;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${t.choiceA} vs ${t.choiceB}',
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '→ $chosenLabel',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.accent == const Color(0xFFCCFF00)
                                        ? AppColors.accentSurface
                                        : AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                );
              },
            ),

            // 무드 슬라이더
            const Text(
              '오늘 하루 어땠어?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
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
}
