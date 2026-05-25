import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import '../database/database.dart';
import '../theme/colors.dart';
import '../utils/date_utils.dart';
import 'create_test_screen.dart';

class ResultScreen extends StatefulWidget {
  final DailyMood mood;
  final List<Test> tests;

  const ResultScreen({super.key, required this.mood, required this.tests});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final _screenshotCtrl = ScreenshotController();

  Future<void> _shareAsImage() async {
    final Uint8List? image = await _screenshotCtrl.capture();
    if (image == null) return;

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/daylab_report.png');
    await file.writeAsBytes(image);

    await Share.shareXFiles(
      [XFile(file.path)],
      text: '#DayLab ${formatKoreanDate(widget.mood.date)} 하루 리포트',
    );
  }

  @override
  Widget build(BuildContext context) {
    final mood = widget.mood;
    final tests = widget.tests;
    final avg = (mood.mood + mood.productivity + mood.energy + mood.sleep) / 4;

    return Scaffold(
      appBar: AppBar(
        title: const Text('하루 리포트', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          // 캡처 대상 영역
          Screenshot(
            controller: _screenshotCtrl,
            child: Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.all(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatKoreanDate(mood.date),
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 16),

                  // 종합 점수
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: avg >= 3.5 ? AppColors.accent : AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TODAY\'S SCORE',
                                style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1,
                                  color: avg >= 3.5 ? AppColors.textPrimary : AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text('${avg.toStringAsFixed(1)} / 5.0', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                            ],
                          ),
                        ),
                        Icon(
                          avg >= 4 ? Icons.sentiment_very_satisfied : avg >= 3 ? Icons.sentiment_satisfied : Icons.sentiment_dissatisfied,
                          size: 36, color: AppColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 상세 지표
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
                        const Text('상세 지표', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 16),
                        _metricRow('기분', mood.mood, Icons.mood),
                        _metricRow('생산성', mood.productivity, Icons.bolt),
                        _metricRow('에너지', mood.energy, Icons.battery_charging_full),
                        _metricRow('수면', mood.sleep, Icons.bedtime),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 오늘의 선택
                  if (tests.isNotEmpty)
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
                          const Text('오늘의 선택', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 12),
                          ...tests.map((t) {
                            final label = t.chosen == 'A' ? t.choiceA : t.choiceB;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(child: Text('${t.choiceA} vs ${t.choiceB}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(4)),
                                    child: Text('→ $label', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),

                  if (mood.memo != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('NOTES', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 8),
                          Text(mood.memo!, style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 이미지 공유
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _shareAsImage,
              icon: const Icon(Icons.image),
              label: const Text('카드로 공유', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
          const SizedBox(height: 8),

          // 텍스트 공유
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton.icon(
              onPressed: () {
                final text = '${formatKoreanDate(mood.date)} 하루 점수: ${avg.toStringAsFixed(1)}/5.0\n'
                    '기분${mood.mood} 생산성${mood.productivity} 에너지${mood.energy} 수면${mood.sleep}\n'
                    '#DayLab';
                Share.share(text);
              },
              icon: const Icon(Icons.share),
              label: const Text('텍스트로 공유', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),

          if (tests.isNotEmpty) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => CreateTestScreen(prefillA: tests.first.choiceA, prefillB: tests.first.choiceB),
                    ),
                  );
                },
                icon: const Icon(Icons.refresh),
                label: const Text('재실험', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _metricRow(String label, int value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const Spacer(),
          ...List.generate(5, (i) => Icon(Icons.circle, size: 10, color: i < value ? AppColors.textPrimary : AppColors.border)),
          const SizedBox(width: 8),
          Text('$value', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
