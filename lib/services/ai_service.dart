import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database.dart';

class AiService {
  static const _prefKey = 'gemini_api_key';
  static const _prefSource = 'gemini_key_source'; // 'env' or 'custom'

  // 모델 우선순위 (첫 번째가 429면 다음 모델 시도)
  static const _models = [
    'gemini-2.5-flash-lite',
    'gemini-2.0-flash',
  ];

  // ── API 키 관리 ──

  /// 키 소스 저장 ('env' or 'custom')
  static Future<void> setKeySource(String source) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefSource, source);
  }

  /// 키 소스 조회
  static Future<String> getKeySource() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefSource) ?? 'env';
  }

  /// 커스텀 API 키 저장
  static Future<void> saveCustomKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, key);
  }

  /// 커스텀 API 키 조회
  static Future<String?> getCustomKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefKey);
  }

  /// .env 키 조회
  static String? getEnvKey() {
    final key = dotenv.env['GEMINI_API_KEY'];
    if (key != null && key.isNotEmpty && !key.contains('여기에')) return key;
    return null;
  }

  /// 현재 활성 API 키 (소스에 따라)
  static Future<String?> getApiKey() async {
    final source = await getKeySource();
    if (source == 'custom') {
      final custom = await getCustomKey();
      if (custom != null && custom.isNotEmpty) return custom;
    }
    return getEnvKey();
  }

  /// 커스텀 키 삭제
  static Future<void> clearCustomKey() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);
  }

  // ── AI 분석 ──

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
    final requestBody = jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'text': '''당신은 DayLab 앱의 AI 분석가이자, 유저의 라이프 코치예요.
유저가 매일 A/B 선택(예: 커피 vs 밀크티)을 하고, 하루 끝에 기분/생산성/에너지/수면을 1~5로 기록해요.

아래는 유저의 최근 기록이에요:

$summary

이 데이터를 분석해서 재밌고 인사이트 있는 리포트를 써주세요.

톤:
- 친한 친구가 데이터 보고 분석해주는 느낌 (해요체)
- 구체적인 숫자를 근거로 들기
- 살짝 위트 있게, 근데 억지 유머는 금지

구조 (이 순서대로):
1. 한 줄 요약 (핵심 발견을 임팩트 있게)
2. 선택별 비교 (A 고른 날 vs B 고른 날, 어떤 지표가 얼마나 달랐는지)
3. 숨은 패턴 (요일별, 연속 선택, 특정 조합 등 재밌는 발견)
4. 아쉬운 점 하나 (솔직하게, 근데 부드럽게)
5. 내일을 위한 한 줄 추천

분량: 6~8문장. 이모지 없이.''',
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.9,
        'maxOutputTokens': 800,
      },
    });

    // 모델 순서대로 시도 + 재시도
    for (final model in _models) {
      for (int attempt = 0; attempt < 2; attempt++) {
        try {
          debugPrint('[AI] 시도: $model (${attempt + 1}회차)');
          final url = Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey',
          );

          final response = await http.post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: requestBody,
          );

          debugPrint('[AI] $model 응답: ${response.statusCode}');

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
            debugPrint('[AI] $model 429 rate limit');
            if (attempt == 0) {
              await Future.delayed(const Duration(seconds: 3));
              continue; // 재시도
            }
            break; // 다음 모델로
          } else {
            debugPrint('[AI] $model 에러: ${response.body}');
            return 'API 오류 (${response.statusCode}). 잠시 후 다시 시도해주세요.';
          }
        } catch (e) {
          debugPrint('[AI] $model 예외: $e');
          if (attempt == 0) {
            await Future.delayed(const Duration(seconds: 2));
            continue;
          }
          break;
        }
      }
    }

    return '요청이 너무 많아요. 1분 후 다시 시도해주세요.';
  }

  static String _buildDataSummary(List<Test> tests, List<DailyMood> moods) {
    final buf = StringBuffer();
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
