import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show Value;
import 'package:provider/provider.dart';
import '../database/database.dart';
import '../core/ux_writing.dart';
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
  String? _chosen;
  bool _addToFavorites = false;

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

    final a = _choiceACtrl.text.trim();
    final b = _choiceBCtrl.text.trim();

    await db.insertTest(TestsCompanion(
      choiceA: Value(a),
      choiceB: Value(b),
      chosen: Value(_chosen!),
      date: Value(today),
      createdAt: Value(debugNow),
    ));

    if (_addToFavorites) {
      // 중복 체크 없이 추가 (간단하게)
      await db.insertFavorite(FavoriteTestsCompanion(
        choiceA: Value(a),
        choiceB: Value(b),
        createdAt: Value(debugNow),
      ));
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(UxText.createTitle, style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label(UxText.createLabelA),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _choiceACtrl,
                        decoration: const InputDecoration(hintText: UxText.createHintA),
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
                      _label(UxText.createLabelB),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _choiceBCtrl,
                        decoration: const InputDecoration(hintText: UxText.createHintB),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            if (_hasChoices) ...[
              const Text(
                UxText.createChooseTitle,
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
              const SizedBox(height: 20),
              // 즐겨찾기 추가
              GestureDetector(
                onTap: () => setState(() => _addToFavorites = !_addToFavorites),
                child: Row(
                  children: [
                    Icon(
                      _addToFavorites ? Icons.bookmark : Icons.bookmark_border,
                      size: 20,
                      color: _addToFavorites ? AppColors.accent : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '다음에도 이 실험 할래요',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _addToFavorites ? AppColors.textPrimary : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isValid ? _submit : null,
                child: const Text(
                  UxText.createDone,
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
