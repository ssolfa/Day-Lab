import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';

class CreateTestScreen extends StatefulWidget {
  final String? prefillTopic;
  final String? prefillA;
  final String? prefillB;

  const CreateTestScreen({super.key, this.prefillTopic, this.prefillA, this.prefillB});

  @override
  State<CreateTestScreen> createState() => _CreateTestScreenState();
}

class _CreateTestScreenState extends State<CreateTestScreen> {
  late final TextEditingController _topicCtrl;
  late final TextEditingController _choiceACtrl;
  late final TextEditingController _choiceBCtrl;
  int _duration = 6;

  static const _durations = [3, 6, 10, 14];

  @override
  void initState() {
    super.initState();
    _topicCtrl = TextEditingController(text: widget.prefillTopic);
    _choiceACtrl = TextEditingController(text: widget.prefillA);
    _choiceBCtrl = TextEditingController(text: widget.prefillB);
  }

  @override
  void dispose() {
    _topicCtrl.dispose();
    _choiceACtrl.dispose();
    _choiceBCtrl.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _topicCtrl.text.trim().isNotEmpty &&
      _choiceACtrl.text.trim().isNotEmpty &&
      _choiceBCtrl.text.trim().isNotEmpty;

  Future<void> _submit() async {
    if (!_isValid) return;
    final db = context.read<AppDatabase>();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    await db.insertTest(TestsCompanion(
      topic: Value(_topicCtrl.text.trim()),
      choiceA: Value(_choiceACtrl.text.trim()),
      choiceB: Value(_choiceBCtrl.text.trim()),
      durationDays: Value(_duration),
      startDate: Value(today),
      endDate: Value(today.add(Duration(days: _duration))),
    ));

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('새 테스트', style: TextStyle(fontWeight: FontWeight.w800))),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: [
            // 주제
            _label('테스트 주제'),
            const SizedBox(height: 6),
            TextField(
              controller: _topicCtrl,
              decoration: const InputDecoration(hintText: '예: 매일 아침 사과 먹기'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 24),

            // 선택지 A / B
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('선택지 A'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _choiceACtrl,
                        decoration: const InputDecoration(hintText: '커피'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('선택지 B'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _choiceBCtrl,
                        decoration: const InputDecoration(hintText: '밀크티'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 기간
            _label('테스트 기간'),
            const SizedBox(height: 10),
            Row(
              children: _durations.map((d) {
                final selected = _duration == d;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: GestureDetector(
                      onTap: () => setState(() => _duration = d),
                      child: Container(
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.accentSurface : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.textPrimary,
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: Text(
                          '$d일',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: selected ? AppColors.accent : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),

            // CTA
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isValid ? _submit : null,
                child: const Text(
                  '테스트 시작',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
    );
  }
}
