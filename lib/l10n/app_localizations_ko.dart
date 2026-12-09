// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '파일명 변경 미리보기';

  @override
  String get appDescription => '파일에 접근하지 않고 파일명 변경 결과와 중복을 미리 확인하세요.';

  @override
  String get languageMenuTooltip => '언어 선택';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get appearanceTooltip => '화면 스타일 선택';

  @override
  String get appearanceMaterial => '머티리얼';

  @override
  String get appearanceFlat => '플랫';

  @override
  String get appearanceSoft => '소프트';

  @override
  String get purpose =>
      '파일에 접근하거나 이름을 바꾸지 않고 결과를 확인합니다. 빈 줄을 제외하고 한 줄에 파일명 하나를 입력하세요.';

  @override
  String get currentFilenames => '현재 파일명';

  @override
  String get filenamesHint => '사진 1.jpg\n사진 2.jpg';

  @override
  String get findText => '찾을 텍스트';

  @override
  String get replaceWith => '바꿀 텍스트';

  @override
  String get prefix => '접두사';

  @override
  String get suffix => '접미사';

  @override
  String get stemOnly => '파일명 본문에만 적용';

  @override
  String get previewChanges => '변경 미리보기';

  @override
  String get clearInput => '입력 지우기';

  @override
  String get previewResults => '미리보기 결과';

  @override
  String changedCount(int count) {
    return '변경: $count';
  }

  @override
  String unchangedCount(int count) {
    return '변경 없음: $count';
  }

  @override
  String collisionsCount(int count) {
    return '중복: $count';
  }

  @override
  String rowNumber(int row) {
    return '$row행';
  }

  @override
  String duplicateRows(String rows) {
    return '$rows행의 변경 파일명이 중복됩니다';
  }

  @override
  String get errorNoFilenames => '파일명을 하나 이상 입력하세요.';

  @override
  String get errorTooManyCharacters => '입력은 50,000자를 초과할 수 없습니다.';

  @override
  String get errorTooManyFilenames => '파일명은 500개 이하로 입력하세요.';

  @override
  String get errorNoRule => '변경 규칙을 하나 이상 추가하세요.';

  @override
  String get errorForbiddenCharacter => '파일명과 규칙에는 제어 문자, /, \\를 사용할 수 없습니다.';

  @override
  String get errorEmptyProposedName => '규칙 적용 후 파일명이 비어 있습니다.';

  @override
  String get errorProposedNameTooLong => '변경 파일명이 유니코드 문자 255자를 초과합니다.';

  @override
  String get helpTooltip => '도움말 및 안내';

  @override
  String get helpTitle => '파일명 변경 미리보기 안내';

  @override
  String get helpProblemSolvedTitle => '해결하는 문제';

  @override
  String get helpProblemSolvedContent =>
      '찾아 바꾸기, 접두사, 접미사를 적용했을 때 파일명 목록이 어떻게 바뀌는지 보여 주고 똑같아지는 변경 파일명을 표시합니다. 실제 파일을 열거나 이름을 바꾸거나 접근하지 않습니다.';

  @override
  String get helpHowToUseTitle => '사용 방법';

  @override
  String get helpHowToUseContent =>
      '1. 현재 파일명에 한 줄에 하나씩 이름을 입력하거나 붙여 넣습니다. 빈 줄은 무시되고 앞뒤 공백은 제거됩니다.\n2. 찾을 텍스트, 바꿀 텍스트, 접두사, 접미사 중 필요한 항목을 채웁니다. 찾을 텍스트는 대소문자를 구분하며, 비워 두면 접두사나 접미사만 추가합니다.\n3. 파일명 본문에만 적용을 켜 두면 마지막 점 뒤의 확장자는 그대로 두고, 끄면 이름 전체를 바꿉니다.\n4. 변경 미리보기를 누릅니다. 입력 지우기는 모든 입력과 미리보기를 지웁니다.';

  @override
  String get helpReadingResultsTitle => '결과 확인';

  @override
  String get helpReadingResultsContent =>
      '변경, 변경 없음, 중복은 목록 전체를 요약합니다. 각 행에는 행 번호, 원래 이름, 화살표 뒤의 변경 파일명이 표시됩니다. 규칙은 찾을 텍스트를 모두 바꾼 뒤 접두사, 접미사 순서로 적용됩니다. 변경 파일명이 정확히 같으면 해당 행마다 중복된 행 번호와 함께 경고가 표시됩니다.';

  @override
  String get helpExampleTitle => '대표 예시';

  @override
  String get helpExampleContent =>
      '현재 파일명: photo 1.jpg, photo 2.jpg, photo 3.jpg\n찾을 텍스트: photo · 바꿀 텍스트: trip · 접미사: _web · 파일명 본문에만 적용: 켬\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\n변경: 3 · 변경 없음: 0 · 중복: 0';

  @override
  String get helpLimitsTitle => '검증 및 제한사항';

  @override
  String get helpLimitsContent =>
      '파일명은 1~500개, 전체 50,000자 이하로 입력하고 바꿀 텍스트와 다른 찾을 텍스트, 접두사, 접미사 중 하나 이상을 지정해야 합니다. 이름과 규칙에는 제어 문자, /, \\를 쓸 수 없습니다. 규칙 결과가 빈 이름이거나 유니코드 문자 255자를 넘으면 안 됩니다. 본문만 적용할 때 첫 글자나 마지막 글자인 점은 확장자 구분자로 보지 않습니다. 중복은 대소문자를 구분하는 정확한 일치로 판단하며, 운영체제별 파일명 규칙은 검사하지 않습니다. 오류가 나도 마지막 유효한 미리보기는 화면에 남습니다.';

  @override
  String get helpDataAndPrivacyTitle => '로컬 데이터 및 광고';

  @override
  String get helpDataAndPrivacyContent =>
      '최근 파일명, 규칙, 미리보기 결과는 이 기기에만 저장되며 다음에 앱을 열 때 복원됩니다. 입력 지우기를 누르면 삭제됩니다. 앱은 파일을 읽거나 이름을 바꾸거나 저장하지 않고, 클립보드를 스스로 읽지 않으며, 저장소 권한이나 계정도 필요 없습니다. 앱 자체는 서버로 아무것도 전송하지 않습니다. 미리보기는 결과 복사를 눌러 텍스트를 클립보드에 넣거나, 결과 공유를 눌러 파일명을 포함한 텍스트를 시스템 공유 시트에서 고른 앱에 넘길 때만 앱 밖으로 나갑니다. 그 뒤 텍스트가 어디로 가는지는 해당 앱이 정합니다.선택한 언어와 화면 스타일도 이 기기에 저장됩니다. 화면 하단의 표준 AdMob 배너만 네트워크를 사용합니다.';

  @override
  String get adPrivacyOptions => '광고 개인정보 설정';

  @override
  String get adPrivacyError => '개인정보 설정을 열 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get copyResultTooltip => '결과 복사';

  @override
  String get shareResultTooltip => '결과 공유';

  @override
  String get resultCopied => '결과를 복사했습니다';

  @override
  String get tryExample => '예시로 해 보기';
}
