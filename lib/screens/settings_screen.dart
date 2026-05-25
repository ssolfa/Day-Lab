import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database.dart';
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
    final picked = await showTimePicker(
      context: context,
      initialTime: _notifTime,
    );
    if (picked == null) return;

    final granted = await NotificationService.requestPermission();
    if (!granted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('알림 권한이 필요합니다')),
        );
      }
      return;
    }

    await NotificationService.scheduleDailyReminder(hour: picked.hour, minute: picked.minute);
    if (mounted) {
      setState(() => _notifTime = picked);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('매일 ${_formatTime(picked)}에 알림을 보내드릴게요')),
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
                  // 다크모드
                  _tile(
                    icon: Icons.dark_mode,
                    title: '다크모드',
                    trailing: Switch(
                      value: themeNotifier.isDark,
                      onChanged: (_) => themeNotifier.toggle(),
                    ),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  // 알림 시간
                  _tile(
                    icon: Icons.notifications_outlined,
                    title: '알림 시간',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatTime(_notifTime),
                          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
                      ],
                    ),
                    onTap: _pickTime,
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  // 데이터 초기화
                  _tile(
                    icon: Icons.delete_forever,
                    title: '데이터 초기화',
                    titleColor: AppColors.danger,
                    trailing: Icon(Icons.warning_amber, color: AppColors.danger, size: 20),
                    onTap: () => _showResetDialog(context, db),
                  ),
                ],
              ),
            ),

            // 디버그 섹션 (debug 모드에서만)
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
                            'DEBUG',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                              color: AppColors.danger,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            debugDateLabel,
                            style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    _tile(
                      icon: Icons.skip_next,
                      title: '다음 날로 이동',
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
                      title: '날짜 리셋',
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () {
                        debugResetDate();
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('실제 시간으로 리셋')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 40),

            // 앱 정보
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
      title: Text(
        title,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: titleColor),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  void _showResetDialog(BuildContext context, AppDatabase db) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('데이터 초기화'),
        content: const Text('모든 테스트 및 기록이 삭제됩니다. 되돌릴 수 없습니다.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('취소')),
          TextButton(
            onPressed: () {
              db.deleteAllData();
              NotificationService.cancelAll();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('모든 데이터가 삭제되었습니다')),
              );
            },
            child: const Text('초기화', style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}
