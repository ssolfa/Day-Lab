import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../core/ux_writing.dart';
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
  final Map<int, int> _customValues = {}; // metricId → value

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

    // 커스텀 지표 저장
    for (final entry in _customValues.entries) {
      await db.insertCustomValue(CustomMetricValuesCompanion(
        metricId: Value(entry.key),
        date: Value(today),
        value: Value(entry.value),
      ));
    }

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(UxText.checkInToast),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  static const _iconMap = <String, IconData>{
    'star': Icons.star,
    'fitness': Icons.fitness_center,
    'palette': Icons.palette,
    'lightbulb': Icons.lightbulb,
    'restaurant': Icons.restaurant,
    'favorite': Icons.favorite,
    'school': Icons.school,
    'emoji_objects': Icons.emoji_objects,
  };

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final today = debugToday;

    return Scaffold(
      appBar: AppBar(
        title: const Text(UxText.checkInTitle, style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 60),
          children: [
            // 오늘의 테스트
            StreamBuilder<List<Test>>(
              stream: db.watchTestsForDate(today),
              builder: (context, snap) {
                final tests = snap.data ?? [];
                if (tests.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(UxText.checkInNoTests, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      UxText.checkInTodayChoices,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textSecondary, letterSpacing: 1),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 90,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: tests.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, i) {
                          final t = tests[i];
                          return Container(
                            width: 170,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('${t.choiceA} vs ${t.choiceB}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 6),
                                Row(children: [_chip(t.choiceA, t.chosen == 'A'), const SizedBox(width: 6), _chip(t.choiceB, t.chosen == 'B')]),
                              ],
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

            // 기본 슬라이더
            const Text(UxText.checkInMoodTitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            MetricSlider(icon: Icons.mood, label: 'Mood', value: _mood, onChanged: (v) => setState(() => _mood = v)),
            const SizedBox(height: 20),
            MetricSlider(icon: Icons.bolt, label: 'Productivity', value: _productivity, onChanged: (v) => setState(() => _productivity = v)),
            const SizedBox(height: 20),
            MetricSlider(icon: Icons.battery_charging_full, label: 'Energy', value: _energy, onChanged: (v) => setState(() => _energy = v)),
            const SizedBox(height: 20),
            MetricSlider(icon: Icons.bedtime, label: 'Sleep', value: _sleep, onChanged: (v) => setState(() => _sleep = v)),

            // 커스텀 지표 슬라이더
            StreamBuilder<List<CustomMetric>>(
              stream: db.watchCustomMetrics(),
              builder: (context, snap) {
                final metrics = snap.data ?? [];
                return Column(
                  children: [
                    ...metrics.map((m) {
                      _customValues.putIfAbsent(m.id, () => 3);
                      return Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: MetricSlider(
                          icon: _iconMap[m.icon] ?? Icons.star,
                          label: m.name,
                          value: _customValues[m.id]!,
                          onChanged: (v) => setState(() => _customValues[m.id] = v),
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    // 지표 추가 버튼
                    GestureDetector(
                      onTap: () => _showAddMetricDialog(context, db),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add, size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '나만의 지표 추가',
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 28),

            // 메모
            Text(UxText.checkInNotes, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            TextField(controller: _memoCtrl, maxLines: 3, decoration: const InputDecoration(hintText: UxText.checkInNotesHint)),
            const SizedBox(height: 32),

            // CTA
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text(UxText.checkInSubmit, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.accent : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: selected ? AppColors.accent : AppColors.border, width: selected ? 2 : 1),
      ),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? AppColors.textPrimary : AppColors.textSecondary)),
    );
  }

  void _showAddMetricDialog(BuildContext context, AppDatabase db) {
    final ctrl = TextEditingController();
    String selectedIcon = 'star';
    const icons = ['star', 'fitness', 'palette', 'lightbulb', 'restaurant', 'favorite', 'school', 'emoji_objects'];

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('새 지표'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: ctrl, decoration: const InputDecoration(hintText: '예) 창의력')),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: icons.map((iconName) {
                  final selected = selectedIcon == iconName;
                  return GestureDetector(
                    onTap: () => setDialogState(() => selectedIcon = iconName),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.accent : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: selected ? AppColors.accent : AppColors.border),
                      ),
                      child: Icon(_iconMap[iconName] ?? Icons.star, size: 20),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(UxText.cancel)),
            TextButton(
              onPressed: () {
                final name = ctrl.text.trim();
                if (name.isNotEmpty) {
                  db.insertCustomMetric(CustomMetricsCompanion(
                    name: Value(name),
                    icon: Value(selectedIcon),
                  ));
                  Navigator.pop(ctx);
                }
              },
              child: const Text('추가'),
            ),
          ],
        ),
      ),
    );
  }
}
