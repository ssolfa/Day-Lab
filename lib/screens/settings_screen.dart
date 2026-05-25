import 'dart:math';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../core/ux_writing.dart';
import '../services/ai_service.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  TimeOfDay _notifTime = const TimeOfDay(hour: 21, minute: 0);

  @override
  void initState() {
    super.initState();
    _loadNotifTime();
  }

  Future<void> _loadNotifTime() async {
    final time = await NotificationService.getSavedTime();
    if (mounted) setState(() => _notifTime = time);
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final period = t.period == DayPeriod.am ? '오전' : '오후';
    return '$period $hour:${t.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _notifTime);
    if (picked == null) return;

    final granted = await NotificationService.requestPermission();
    if (!granted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(UxText.settingsNotifDenied)),
        );
      }
      return;
    }

    await NotificationService.scheduleDailyReminder(hour: picked.hour, minute: picked.minute);
    if (mounted) {
      setState(() => _notifTime = picked);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(UxText.settingsNotifSet(_formatTime(picked)))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();
    final db = context.read<AppDatabase>();

    return Scaffold(
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _tile(
                    icon: Icons.dark_mode,
                    title: UxText.settingsDarkMode,
                    trailing: Switch(
                      value: themeNotifier.isDark,
                      onChanged: (_) => themeNotifier.toggle(),
                    ),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _tile(
                    icon: Icons.notifications_outlined,
                    title: UxText.settingsNotifTime,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_formatTime(_notifTime), style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                        const SizedBox(width: 4),
                        Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
                      ],
                    ),
                    onTap: _pickTime,
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  // 커스텀 지표
                  _tile(
                    icon: Icons.tune,
                    title: '나만의 지표 관리',
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => _showCustomMetricsSheet(context, db),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  // Gemini API 키
                  _tile(
                    icon: Icons.smart_toy_outlined,
                    title: 'AI 설정 (Gemini)',
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => _showApiKeyDialog(context),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _tile(
                    icon: Icons.delete_forever,
                    title: UxText.settingsReset,
                    titleColor: AppColors.danger,
                    trailing: Icon(Icons.warning_amber, color: AppColors.danger, size: 20),
                    onTap: () => _showResetDialog(context, db),
                  ),
                ],
              ),
            ),

            if (kDebugMode) ...[
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Row(
                        children: [
                          Icon(Icons.bug_report, size: 16, color: AppColors.danger),
                          const SizedBox(width: 6),
                          Text(
                            UxText.debugSection,
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1, color: AppColors.danger),
                          ),
                          const Spacer(),
                          Text(debugDateLabel, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    _tile(
                      icon: Icons.skip_next,
                      title: UxText.debugAdvanceDay,
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () {
                        debugAdvanceDay();
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('날짜 이동: $debugDateLabel')),
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _tile(
                      icon: Icons.restore,
                      title: UxText.debugResetDate,
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () {
                        debugResetDate();
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text(UxText.debugResetDone)),
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _tile(
                      icon: Icons.dataset,
                      title: '한 달 샘플 데이터 생성',
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () => _generateSampleData(context, db),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 40),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.textPrimary, width: 2),
                    ),
                    child: Icon(Icons.science, size: 28, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  const Text('DayLab', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text('v1.0.0', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    Color? titleColor,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: titleColor),
      title: Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: titleColor)),
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  void _showResetDialog(BuildContext context, AppDatabase db) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(UxText.settingsReset),
        content: const Text(UxText.settingsResetConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text(UxText.cancel)),
          TextButton(
            onPressed: () {
              db.deleteAllData();
              NotificationService.cancelAll();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(UxText.settingsResetDone)),
              );
            },
            child: const Text(UxText.reset, style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }

  void _showCustomMetricsSheet(BuildContext context, AppDatabase db) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.8,
        expand: false,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 8, 8),
              child: Row(
                children: [
                  const Text('나만의 지표', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => _showAddMetricDialog(ctx, db),
                  ),
                ],
              ),
            ),
            Expanded(
              child: StreamBuilder<List<CustomMetric>>(
                stream: db.watchCustomMetrics(),
                builder: (ctx, snap) {
                  final metrics = snap.data ?? [];
                  if (metrics.isEmpty) {
                    return Center(
                      child: Text('+ 버튼으로 지표를 추가해보세요', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                    );
                  }
                  return ListView.separated(
                    controller: scrollCtrl,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: metrics.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (ctx, i) {
                      final m = metrics[i];
                      return ListTile(
                        leading: Icon(_iconFromName(m.icon)),
                        title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                        trailing: IconButton(
                          icon: Icon(Icons.delete_outline, color: AppColors.danger, size: 20),
                          onPressed: () => db.deleteCustomMetric(m.id),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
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
                      child: Icon(_iconFromName(iconName), size: 20),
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

  static IconData _iconFromName(String name) {
    const map = {
      'star': Icons.star,
      'fitness': Icons.fitness_center,
      'palette': Icons.palette,
      'lightbulb': Icons.lightbulb,
      'restaurant': Icons.restaurant,
      'favorite': Icons.favorite,
      'school': Icons.school,
      'emoji_objects': Icons.emoji_objects,
    };
    return map[name] ?? Icons.star;
  }

  void _showApiKeyDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AiSettingsSheet(),
    );
  }

  Future<void> _generateSampleData(BuildContext context, AppDatabase db) async {
    await db.deleteAllData();
    final rng = Random(42);
    final today = DateTime.now();

    // 테스트 주제 풀
    const testPairs = [
      ('커피', '밀크티'),
      ('운동', '산책'),
      ('독서', '유튜브'),
      ('아침형', '저녁형'),
      ('도시락', '외식'),
    ];

    for (int dayOffset = 30; dayOffset >= 0; dayOffset--) {
      final date = DateTime(today.year, today.month, today.day).subtract(Duration(days: dayOffset));

      // 매일 1~3개 테스트 랜덤 생성
      final testCount = 1 + rng.nextInt(3);
      final shuffled = List.of(testPairs)..shuffle(rng);

      for (int t = 0; t < testCount && t < shuffled.length; t++) {
        final pair = shuffled[t];
        final chosen = rng.nextBool() ? 'A' : 'B';

        // 커피 고른 날은 기분 높게, 밀크티는 수면 높게 (패턴 만들기)
        await db.insertTest(TestsCompanion(
          choiceA: Value(pair.$1),
          choiceB: Value(pair.$2),
          chosen: Value(chosen),
          date: Value(date),
          createdAt: Value(date.add(Duration(hours: 9 + rng.nextInt(3)))),
        ));
      }

      // 무드 기록 (선택에 따라 살짝 편향)
      final todayTests = shuffled.take(testCount).toList();
      // 기본 무드 + 랜덤 변동
      int mood = 3 + rng.nextInt(2); // 3~4
      int productivity = 2 + rng.nextInt(3); // 2~4
      int energy = 2 + rng.nextInt(3); // 2~4
      int sleep = 3 + rng.nextInt(2); // 3~4

      // 운동한 날은 에너지/생산성 높게
      if (todayTests.any((p) => p.$1 == '운동')) {
        energy = (energy + 1).clamp(1, 5);
        productivity = (productivity + 1).clamp(1, 5);
      }

      // 독서한 날은 기분 높게
      if (todayTests.any((p) => p.$1 == '독서')) {
        mood = (mood + 1).clamp(1, 5);
      }

      // 주말(토일)은 수면 높게
      if (date.weekday >= 6) {
        sleep = (sleep + 1).clamp(1, 5);
      }

      final memos = [null, null, null, '오늘 좀 피곤했다', '기분 좋은 하루!', '비 왔다', '맛있는 거 먹음', null];

      await db.insertMood(DailyMoodsCompanion(
        date: Value(date),
        mood: Value(mood.clamp(1, 5)),
        productivity: Value(productivity.clamp(1, 5)),
        energy: Value(energy.clamp(1, 5)),
        sleep: Value(sleep.clamp(1, 5)),
        memo: Value(memos[rng.nextInt(memos.length)]),
      ));
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('31일치 샘플 데이터가 생성됐어요!')),
      );
    }
  }
}

class _AiSettingsSheet extends StatefulWidget {
  @override
  State<_AiSettingsSheet> createState() => _AiSettingsSheetState();
}

class _AiSettingsSheetState extends State<_AiSettingsSheet> {
  String _source = 'env';
  final _customCtrl = TextEditingController();
  bool _hasEnvKey = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final source = await AiService.getKeySource();
    final custom = await AiService.getCustomKey();
    final envKey = AiService.getEnvKey();
    if (mounted) {
      setState(() {
        _source = source;
        _hasEnvKey = envKey != null;
        if (custom != null) _customCtrl.text = custom;
      });
    }
  }

  @override
  void dispose() {
    _customCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).viewInsets.bottom + 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36, height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          const Text('AI 설정', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('인사이트에서 AI 분석에 사용할 API 키를 선택해요', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 20),

          // 기본 키 (env)
          _optionTile(
            value: 'env',
            title: '기본 제공 키',
            subtitle: _hasEnvKey ? '설정됨' : '없음',
            enabled: _hasEnvKey,
          ),
          const SizedBox(height: 8),

          // 직접 입력
          _optionTile(
            value: 'custom',
            title: '내 API 키 사용',
            subtitle: 'Google AI Studio에서 발급',
            enabled: true,
          ),

          if (_source == 'custom') ...[
            const SizedBox(height: 12),
            TextField(
              controller: _customCtrl,
              decoration: const InputDecoration(hintText: 'AIza...'),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  final key = _customCtrl.text.trim();
                  if (key.isNotEmpty) {
                    AiService.saveCustomKey(key);
                    AiService.setKeySource('custom');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('내 API 키가 저장됐어요')),
                    );
                  }
                },
                child: const Text('저장', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _optionTile({required String value, required String title, required String subtitle, required bool enabled}) {
    final selected = _source == value;
    return GestureDetector(
      onTap: enabled ? () {
        setState(() => _source = value);
        AiService.setKeySource(value);
      } : null,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              size: 20,
              color: selected ? AppColors.textPrimary : (enabled ? AppColors.textSecondary : AppColors.textTertiary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: enabled ? AppColors.textPrimary : AppColors.textTertiary,
                    ),
                  ),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
