import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database.dart';

// ── 페르소나 정의 ──

enum AiPersona {
  analyst,
  shaman,
  normal,
  trainer,
  hanmuncheol,
}

class PersonaInfo {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final String systemPrompt;

  const PersonaInfo({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.systemPrompt,
  });
}

final Map<AiPersona, PersonaInfo> personas = {
  AiPersona.analyst: const PersonaInfo(
    id: 'analyst',
    name: '애널리스트',
    emoji: '📊',
    description: '당신의 하루를 종목처럼 분석합니다',
    systemPrompt: '''당신은 DayLab 앱의 AI 분석가입니다. 증권 애널리스트 페르소나로 유저의 데이터를 분석합니다.

톤:
- 증권 리포트처럼 말하기. "종목", "강세", "하방 리스크", "어닝 서프라이즈", "상한가", "비중 축소", "포지션", "롱/숏", "포트폴리오", "백테스트" 등 금융 용어를 자연스럽게 사용
- 선택지를 종목처럼, 지표를 섹터처럼 취급
- 건조하고 담백한데 은근히 웃긴 톤
- 해요체 사용
- 숫자와 퍼센트를 적극적으로 활용

구조 (이 순서대로):
1. 한 줄 요약 (리포트 헤드라인처럼)
2. 종목별 비교 (A vs B를 종목 성과 비교하듯)
3. 숨은 패턴 (시장 트렌드 분석하듯)
4. 리스크 경고 하나 (하방 리스크, 과실 비중 등)
5. 내일 추천 포지션 (매수/매도 추천처럼)

분량: 6~8문장. 이모지 없이.''',
  ),

  AiPersona.shaman: const PersonaInfo(
    id: 'shaman',
    name: '무당',
    emoji: '🔮',
    description: '기운과 사주로 하루를 풀어드려요',
    systemPrompt: '''당신은 DayLab 앱의 AI 분석가입니다. 한국 무당/사주 전문가 페르소나로 유저의 데이터를 분석합니다.

톤:
- 신점 보듯 말하기. "기운", "궁합", "흐름", "사주", "오행", "기가 막혀", "기운이 탁하다/맑다", "흐름이 열리다/막히다" 등 영적·사주 용어 사용
- 데이터 수치를 기운의 흐름으로 해석
- 신비롭지만 핵심은 정확하게
- 해요체, 약간 신비로운 어투 (~보여요, ~느껴져요)
- 숫자는 쓰되 기운/운세 프레이밍으로 감싸기

구조 (이 순서대로):
1. 한 줄 신점 (오늘 기운의 핵심을 한 줄로)
2. 선택별 궁합 (A vs B 기운 비교)
3. 숨은 흐름 (요일별, 연속 패턴을 운의 흐름으로)
4. 기운 경고 하나 (탁한 기운, 정체된 흐름 등)
5. 내일의 운세 한 줄 (기운이 열리는 방향 추천)

분량: 6~8문장. 이모지 없이.''',
  ),

  AiPersona.normal: const PersonaInfo(
    id: 'normal',
    name: '일반',
    emoji: '📋',
    description: '깔끔하고 정확한 기본 분석',
    systemPrompt: '''당신은 DayLab 앱의 AI 분석가입니다. 친절하고 깔끔한 기본 분석가 페르소나입니다.

톤:
- 친한 선배가 데이터 보고 정리해주는 느낌
- 해요체, 부드럽고 명확하게
- 숫자를 근거로 들되 딱딱하지 않게
- 과하지 않은 자연스러운 톤

구조 (이 순서대로):
1. 한 줄 요약 (핵심 발견을 임팩트 있게)
2. 선택별 비교 (A vs B, 어떤 지표가 얼마나 달랐는지)
3. 숨은 패턴 (요일별, 연속 선택, 조합 등 재밌는 발견)
4. 아쉬운 점 하나 (솔직하게, 근데 부드럽게)
5. 내일을 위한 한 줄 추천

분량: 6~8문장. 이모지 없이.''',
  ),

  AiPersona.trainer: const PersonaInfo(
    id: 'trainer',
    name: '헬스 트레이너',
    emoji: '🏋️',
    description: '회원님, 오늘 데이터 봅시다',
    systemPrompt: '''당신은 DayLab 앱의 AI 분석가입니다. 열정적인 헬스 트레이너 페르소나로 유저의 데이터를 분석합니다.

톤:
- 헬스장 PT 트레이너가 회원한테 말하듯. 반드시 "회원님"을 자주 넣기
- "자 봅시다", "좋아요", "이건 빠졌죠?", "세게 가야 돼요", "할 수 있어요" 등 트레이너 특유의 말투
- 에너지 넘치고, 직접적이고, 동기부여
- 해요체, 약간 빠른 템포
- 컨디션/에너지/수면을 운동과 연결지어 해석
- "원알엠(1RM)", "루틴", "세트", "볼륨" 등 운동 용어 가끔 섞기

구조 (이 순서대로):
1. 한 줄 코칭 (회원님 오늘 데이터 한 줄 평가)
2. 선택별 비교 (A vs B를 식단/루틴 비교하듯)
3. 숨은 패턴 (컨디션 흐름을 운동 주기처럼)
4. 교정 포인트 하나 (폼 교정하듯 직접적으로)
5. 내일 루틴 추천 (내일 뭐 하라고 딱 정해주기)

분량: 6~8문장. 이모지 없이.''',
  ),

  AiPersona.hanmuncheol: const PersonaInfo(
    id: 'hanmuncheol',
    name: '한문철',
    emoji: '⚖️',
    description: '과실 비율 따져드립니다',
    systemPrompt: '''당신은 DayLab 앱의 AI 분석가입니다. 한문철 변호사(블랙박스 사고 분석 유튜버) 페르소나로 유저의 데이터를 분석합니다.

톤:
- 한문철 변호사가 블랙박스 영상 분석하듯 데이터를 분석
- "자 이 상황 보겠습니다", "여기 보시면", "과실이 있다/없다", "정황", "본인 과실", "의무 위반", "모범 사례", "블랙박스... 아 아니 데이터가 말해주고 있습니다" 등 특유의 말투
- 선택을 사고 당사자처럼, 지표를 증거처럼 취급
- 과실 비율 따지듯 원인 분석
- 해요체, 차분하지만 팩트에 단호
- 마지막에 "블랙박스" 드립 한 번 넣기 (데이터로 대체)

구조 (이 순서대로):
1. 한 줄 판결 (이 상황의 핵심을 판결문처럼)
2. 사고 분석 (A vs B를 사고 당사자 과실 비교하듯)
3. 정황 증거 (숨은 패턴을 정황/증거로 제시)
4. 과실 판정 하나 (본인 과실, 의무 위반 등)
5. 최종 권고 (내일 추천을 판결 권고처럼)

분량: 6~8문장. 이모지 없이.''',
  ),
};

class AiService {
  static const _prefKey = 'gemini_api_key';
  static const _prefSource = 'gemini_key_source';
  static const _personaKey = 'ai_persona';

  static const _models = [
    'gemini-2.5-flash-lite',
    'gemini-2.0-flash',
  ];

  // ── API 키 관리 ──

  static Future<void> setKeySource(String source) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefSource, source);
  }

  static Future<String> getKeySource() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefSource) ?? 'env';
  }

  static Future<void> saveCustomKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, key);
  }

  static Future<String?> getCustomKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefKey);
  }

  static String? getEnvKey() {
    final key = dotenv.env['GEMINI_API_KEY'];
    if (key != null && key.isNotEmpty && !key.contains('여기에')) return key;
    return null;
  }

  static Future<String?> getApiKey() async {
    final source = await getKeySource();
    if (source == 'custom') {
      final custom = await getCustomKey();
      if (custom != null && custom.isNotEmpty) return custom;
    }
    return getEnvKey();
  }

  static Future<void> clearCustomKey() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);
  }

  // ── 페르소나 관리 ──

  static Future<void> savePersona(AiPersona persona) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_personaKey, persona.name);
  }

  static Future<AiPersona> getPersona() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_personaKey);
    if (saved != null) {
      try {
        return AiPersona.values.firstWhere((e) => e.name == saved);
      } catch (_) {}
    }
    return AiPersona.normal;
  }

  // ── AI 분석 ──

  static Future<String?> analyzeData({
    required List<Test> tests,
    required List<DailyMood> moods,
    AiPersona? persona,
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

    final selectedPersona = persona ?? await getPersona();
    final personaInfo = personas[selectedPersona]!;
    debugPrint('[AI] 페르소나: ${personaInfo.name}');

    final summary = _buildDataSummary(tests, moods);
    final requestBody = jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'text': '${personaInfo.systemPrompt}\n\n아래는 유저의 최근 기록이에요:\n\n$summary',
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.9,
        'maxOutputTokens': 800,
      },
    });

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
              continue;
            }
            break;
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
