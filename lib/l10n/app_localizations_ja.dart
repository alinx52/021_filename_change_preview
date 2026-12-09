// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'ファイル名変更プレビュー';

  @override
  String get appDescription => 'ファイルにアクセスせず、ファイル名の変更と重複を確認します。';

  @override
  String get languageMenuTooltip => '言語を選択';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get appearanceTooltip => '外観を選択';

  @override
  String get appearanceMaterial => 'マテリアル';

  @override
  String get appearanceFlat => 'フラット';

  @override
  String get appearanceSoft => 'ソフト';

  @override
  String get purpose =>
      'ファイルにアクセスしたり名前を変更したりせずに結果を確認します。空白行を除き、1行に1つのファイル名を入力してください。';

  @override
  String get currentFilenames => '現在のファイル名';

  @override
  String get filenamesHint => '写真 1.jpg\n写真 2.jpg';

  @override
  String get findText => '検索する文字列';

  @override
  String get replaceWith => '置換後の文字列';

  @override
  String get prefix => '接頭辞';

  @override
  String get suffix => '接尾辞';

  @override
  String get stemOnly => 'ファイル名の本体のみに適用';

  @override
  String get previewChanges => '変更をプレビュー';

  @override
  String get clearInput => '入力を消去';

  @override
  String get previewResults => 'プレビュー結果';

  @override
  String changedCount(int count) {
    return '変更: $count';
  }

  @override
  String unchangedCount(int count) {
    return '未変更: $count';
  }

  @override
  String collisionsCount(int count) {
    return '重複: $count';
  }

  @override
  String rowNumber(int row) {
    return '$row 行目';
  }

  @override
  String duplicateRows(String rows) {
    return '変更後の名前が $rows 行目で重複しています';
  }

  @override
  String get errorNoFilenames => 'ファイル名を1つ以上入力してください。';

  @override
  String get errorTooManyCharacters => '入力は50,000文字以内にしてください。';

  @override
  String get errorTooManyFilenames => 'ファイル名は500個以内にしてください。';

  @override
  String get errorNoRule => '変更ルールを1つ以上追加してください。';

  @override
  String get errorForbiddenCharacter => '名前とルールに制御文字、/、\\ は使用できません。';

  @override
  String get errorEmptyProposedName => 'ルール適用後のファイル名が空です。';

  @override
  String get errorProposedNameTooLong => '変更後のファイル名がUnicode 255文字を超えています。';

  @override
  String get helpTooltip => 'ヘルプと使い方';

  @override
  String get helpTitle => 'ファイル名変更プレビューガイド';

  @override
  String get helpProblemSolvedTitle => '解決する課題';

  @override
  String get helpProblemSolvedContent =>
      '検索と置換、接頭辞、接尾辞を適用したときにファイル名の一覧がどう変わるかを表示し、同じ名前になる変更後の名前に印を付けます。ファイルを開いたり、名前を変更したり、アクセスしたりすることはありません。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '1. 「現在のファイル名」に 1 行に 1 つずつ名前を入力するか貼り付けます。空行は無視され、前後の空白は取り除かれます。\n2. 「検索する文字列」「置換後の文字列」「接頭辞」「接尾辞」のうち必要なものを入力します。検索は大文字と小文字を区別します。空欄にすると接頭辞や接尾辞だけを追加します。\n3. 「ファイル名の本体のみに適用」をオンにすると最後のドット以降の拡張子はそのままになり、オフにすると名前全体を変更します。\n4. 「変更をプレビュー」をタップします。「入力を消去」はすべての入力とプレビューを消去します。';

  @override
  String get helpReadingResultsTitle => '結果の見方';

  @override
  String get helpReadingResultsContent =>
      '「変更」「未変更」「重複」は一覧全体の件数です。各行には行番号、元の名前、矢印の後に変更後の名前が表示されます。ルールは、検索する文字列をすべて置換し、次に接頭辞、最後に接尾辞の順で適用されます。変更後の名前が完全に一致する場合は、それぞれの行に重複している行番号付きの警告が表示されます。';

  @override
  String get helpExampleTitle => '具体例';

  @override
  String get helpExampleContent =>
      '現在のファイル名: photo 1.jpg, photo 2.jpg, photo 3.jpg\n検索する文字列: photo · 置換後の文字列: trip · 接尾辞: _web · ファイル名の本体のみに適用: オン\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\n変更: 3 · 未変更: 0 · 重複: 0';

  @override
  String get helpLimitsTitle => '検証と制限事項';

  @override
  String get helpLimitsContent =>
      'ファイル名は 1〜500 個、合計 50,000 文字以内で入力し、「置換後の文字列」と異なる「検索する文字列」、「接頭辞」、「接尾辞」のいずれかを 1 つ以上設定してください。名前とルールに制御文字、/、\\ は使用できません。ルールの結果が空の名前や Unicode 255 文字を超える名前になってはいけません。本体のみに適用する場合、先頭または末尾のドットは拡張子の区切りとして扱いません。重複は大文字と小文字を区別した完全一致で判定し、OS ごとのファイル名規則は確認しません。エラーが出ても最後の有効なプレビューは画面に残ります。';

  @override
  String get helpDataAndPrivacyTitle => 'ローカルデータと広告';

  @override
  String get helpDataAndPrivacyContent =>
      '最新のファイル名、ルール、プレビュー結果はこの端末にのみ保存され、次にアプリを開いたときに復元されます。「入力を消去」で削除されます。アプリはファイルの読み取り、名前の変更、保存を行わず、クリップボードを自動で読み取りません。ストレージ権限やアカウントも不要で、アプリ自体がサーバーに何かを送信することはありません。プレビューがアプリの外に出るのは、「結果をコピー」をタップしてテキストをクリップボードに入れたときと、「結果を共有」をタップしてファイル名を含むテキストをシステムの共有シートで選んだアプリに渡したときだけです。その後のテキストの送信先は、そのアプリが決めます。選択した言語と外観もこの端末に保存されます。ネットワークを使うのは画面下部の標準 AdMob バナーだけです。';

  @override
  String get adPrivacyOptions => '広告のプライバシー設定';

  @override
  String get adPrivacyError => 'プライバシー設定を開けません。後でもう一度お試しください。';

  @override
  String get copyResultTooltip => '結果をコピー';

  @override
  String get shareResultTooltip => '結果を共有';

  @override
  String get resultCopied => '結果をコピーしました';

  @override
  String get tryExample => '例を試す';
}
