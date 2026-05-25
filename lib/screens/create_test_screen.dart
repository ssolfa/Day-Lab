import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';

class CreateTestScreen extends StatefulWidget {
  final String? prefillA;
  final String? prefillB;

  const CreateTestScreen({super.key, this.prefillA, this.prefillB});

  @override
  State<CreateTestScreen> createState() => _CreateTestScreenState();
}

class _CreateTestScreenState extends State<CreateTestScreen> {
  late final TextEditingController _choiceACtrl;
  late final TextEditingController _choiceBCtrl;
  String? _chosen; // 'A' or 'B' — 아직 안 고르면 null

  @override
  void initState() {
    super.initState();
    _choiceACtrl = TextEditingController(text: widget.prefillA);
    _choiceBCtrl = TextEditingController(text: widget.prefillB);
  }

  @override
  void dispose() {
    _choiceACtrl.dispose();
    _choiceBCtrl.dispose();
    super.dispose();
  }

  bool get _hasChoices =>
      _choiceACtrl.text.trim().isNotEmpty && _choiceBCtrl.text.trim().isNotEmpty;

  bool get _isValid => _hasChoices && _chosen != null;

  Future<void> _submit() async {
    if (!_isValid) return;
    final db = context.read<AppDatabase>();
    final today = debugToday;

    await db.insertTest(TestsCompanion(
      choiceA: Value(_choiceACtrl.text.trim()),
      choiceB: Value(_choiceBCtrl.text.trim()),
      chosen: Value(_chosen!),
      date: Value(today),
      createdAt: Value(debugNow),
    ));

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('새 테스트', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: [
            // 선택지 A / B
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('A'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _choiceACtrl,
                        decoration: const InputDecoration(hintText: '커피'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Text(
                    '  vs  ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('B'),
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
            const SizedBox(height: 32),

            // 오늘 뭘 골랐어?
            if (_hasChoices) ...[
              const Text(
                '오늘 뭘 골랐어?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _choiceButton('A', _choiceACtrl.text.trim())),
                  const SizedBox(width: 12),
                  Expanded(child: _choiceButton('B', _choiceBCtrl.text.trim())),
                ],
              ),
              const SizedBox(height: 40),
            ],

            // CTA
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isValid ? _submit : null,
                child: const Text(
                  '완료',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _choiceButton(String value, String label) {
    final selected = _chosen == value;
    return GestureDetector(
      onTap: () => setState(() => _chosen = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 20),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: selected ? AppColors.textPrimary : AppColors.textSecondary,
          ),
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
