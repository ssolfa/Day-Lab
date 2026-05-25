// DayLab UX Writing 가이드
// 토스 8대 라이팅 원칙 기반
// 해요체 통일 / 잡초 제거 / 핵심만 / 말하듯이 / 권유 > 강요 / 숨은 감정

class UxText {
  UxText._();

  // ── 홈 ──
  static const homeEmpty = '오늘은 어떤 실험을 해볼까요?';
  static const homeEmptySub = '탭해서 시작해보세요';
  static const homeSectionHeader = '오늘의 실험';
  static const homeRecordButton = '하루를 기록할게요';
  static const homeRecordDone = '오늘 기록 완료!';

  // ── 테스트 생성 ──
  static const createTitle = '새 실험';
  static const createLabelA = 'A';
  static const createLabelB = 'B';
  static const createHintA = '예) 커피';
  static const createHintB = '예) 밀크티';
  static const createChooseTitle = '오늘 뭘 골랐어요?';
  static const createDone = '시작하기';

  // ── 기록 (체크인) ──
  static const checkInTitle = '오늘의 기록';
  static const checkInTodayChoices = '오늘의 선택';
  static const checkInMoodTitle = '오늘 하루 어땠어요?';
  static const checkInNotes = '메모';
  static const checkInNotesHint = '한 줄 메모를 남겨보세요';
  static const checkInSubmit = '기록 완료';
  static const checkInToast = '오늘의 기록이 완료됐어요!';
  static const checkInNoTests = '아직 오늘 만든 실험이 없어요';

  // ── 히스토리 ──
  static const historyTitle = '히스토리';
  static const historyEmpty = '아직 기록이 없어요';
  static const historyDayCount = '일의 기록';

  // ── 결과 ──
  static const resultTitle = '하루 리포트';
  static const resultScore = 'TODAY\'S SCORE';
  static const resultMetrics = '상세 지표';
  static const resultChoices = '오늘의 선택';
  static const resultShare = '공유하기';

  // ── 설정 ──
  static const settingsDarkMode = '다크모드';
  static const settingsNotifTime = '알림 시간';
  static const settingsReset = '데이터 초기화';
  static const settingsResetConfirm = '모든 실험과 기록이 사라져요.\n되돌릴 수 없어요.';
  static const settingsResetDone = '모든 데이터가 삭제됐어요';
  static const settingsNotifDenied = '알림 권한이 필요해요';
  static String settingsNotifSet(String time) => '매일 $time에 알려드릴게요';

  // ── AI 추천 ──
  static const aiLabel = 'AI INSIGHT';
  static const aiGood = '좋은 흐름이에요! 이 루틴을 유지해보세요';
  static const aiNeutral = '괜찮아요. 새로운 선택을 시도해볼까요?';
  static const aiBad = '컨디션이 좀 아쉬웠어요. 오늘은 다르게 해볼까요?';

  // ── 공통 ──
  static const cancel = '취소';
  static const delete = '삭제';
  static const reset = '초기화';

  // ── 삭제 확인 ──
  static String deleteTestConfirm(String a, String b) =>
      '"$a vs $b" 실험을 삭제할까요?';

  // ── 인사이트 ──
  static const insightTitle = '인사이트';
  static const insightBanner = '나에게 맞는 선택을 발견했어요!';
  static const insightBannerSub = '탭해서 확인하기';
  static const insightHomeBanner = '인사이트가 도착했어요';
  static const insightHomeBannerSub = '히스토리에서 확인해보세요';
  static const insightEmpty = '데이터가 더 쌓이면 인사이트를 보여드릴게요';
  static const insightDays = '일';
  static const insightBetter = '더 좋았어요';
  static const insightSimilar = '비슷했어요';

  // ── 디버그 ──
  static const debugSection = 'DEBUG';
  static const debugAdvanceDay = '다음 날로 이동';
  static const debugResetDate = '날짜 리셋';
  static const debugResetDone = '실제 시간으로 돌아왔어요';
}
