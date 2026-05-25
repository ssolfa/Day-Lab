import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database.dart';

class AiService {
  static const _prefKey = 'gemini_api_key';

  // ── API 키 관리 ──

  static Future<void> saveApiKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, key);
  }

  static Future<String?> getApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefKey);
    if (saved != null && saved.isNotEmpty) return saved;
    // .env fallback
    final envKey = dotenv.env['GEMINI_API_KEY'];
    if (envKey != null && envKey.isNotEmpty && !envKey.contains('여기에')) return envKey;
    return null;
  }

  static Future<void> clearApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);
  }

  // ── AI 분석 ──

  /// 테스트+무드 데이터로 Gemini 인사이트 요청
  static Future<String?> analyzeData({
    required List<Test> tests,
    required List<DailyMood> moods,
  }) async {
    final apiKey = await getApiKey();
    debugPrint('[AI] apiKey: ${apiKey != null ? "${apiKey.substring(0, 8)}..." : "null"}');
    if (apiKey == null || apiKey.isEmpty) {
      debugPrint('[AI] API 키 없음');
      return null;
    }
    if (moods.length < 3) {
      debugPrint('[AI] 무드 데이터 부족: ${moods.length}개');
      return null;
    }

    final summary = _buildDataSummary(tests, moods);
    debugPrint('[AI] 요청 시작 (테스트 ${tests.length}개, 무드 ${moods.length}개)');

    try {
      final url = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-lite:generateContent?key=$apiKey',
      );

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text': '''당신은 DayLab이라는 개인 A/B 테스트 앱의 AI 분석가예요.
유저가 매일 선택(예: 커피 vs 밀크티)을 기록하고, 하루 끝에 기분/생산성/에너지/수면을 1~5로 기록해요.

아래는 유저의 최근 기록이에요:

$summary

이 데이터를 분석해서 유저에게 짧고 친근한 인사이트를 해요체로 알려주세요.
규칙:
- 어떤 선택이 기분/에너지에 좋았는지 구체적 수치와 함께
- 패턴이 있다면 알려주기 (예: 특정 선택 후 기분이 높다)
- 실용적인 한 줄 추천으로 마무리
- 3~5문장, 이모지 없이, 해요체로 답하기''',
                },
              ],
            },
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 500,
          },
        }),
      );

      debugPrint('[AI] 응답 상태: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final candidates = data['candidates'] as List?;
        if (candidates != null && candidates.isNotEmpty) {
          final parts = candidates[0]['content']['parts'] as List;
          if (parts.isNotEmpty) {
            return parts[0]['text'] as String;
          }
        }
        return null;
      } else if (response.statusCode == 429) {
        return '요청이 너무 많아요. 잠시 후 다시 시도해주세요.';
      } else {
        final body = response.body;
        debugPrint('[AI] 에러: $body');
        return 'API 오류 (${response.statusCode}). 잠시 후 다시 시도해주세요.';
      }
    } catch (e) {
      debugPrint('[AI] 예외: $e');
      return '네트워크 오류가 발생했어요. 인터넷 연결을 확인해주세요.';
    }
  }

  static String _buildDataSummary(List<Test> tests, List<DailyMood> moods) {
    final buf = StringBuffer();

    // 최근 14일만
    final recentMoods = moods.take(14).toList();

    for (final mood in recentMoods) {
      final dateKey = '${mood.date.year}-${mood.date.month}-${mood.date.day}';
      final dayTests = tests.where((t) {
        return '${t.date.year}-${t.date.month}-${t.date.day}' == dateKey;
      }).toList();

      final choices = dayTests.map((t) {
        final label = t.chosen == 'A' ? t.choiceA : t.choiceB;
        return '${t.choiceA}vs${t.choiceB}→$label';
      }).join(', ');

      buf.writeln('${mood.date.month}/${mood.date.day}: '
          '기분${mood.mood} 생산성${mood.productivity} 에너지${mood.energy} 수면${mood.sleep}'
          '${choices.isNotEmpty ? " [$choices]" : ""}'
          '${mood.memo != null ? " 메모:${mood.memo}" : ""}');
    }

    return buf.toString();
  }
}
