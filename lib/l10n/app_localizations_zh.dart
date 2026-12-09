// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '文件名更改预览';

  @override
  String get appDescription => '无需访问文件即可预览文件名更改并发现重复结果。';

  @override
  String get languageMenuTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get purpose => '无需访问文件或重命名即可预览结果。每个非空行输入一个文件名。';

  @override
  String get currentFilenames => '当前文件名';

  @override
  String get filenamesHint => '照片 1.jpg\n照片 2.jpg';

  @override
  String get findText => '查找文本';

  @override
  String get replaceWith => '替换为';

  @override
  String get prefix => '前缀';

  @override
  String get suffix => '后缀';

  @override
  String get stemOnly => '仅应用于文件名主体';

  @override
  String get previewChanges => '预览更改';

  @override
  String get clearInput => '清除输入';

  @override
  String get previewResults => '预览结果';

  @override
  String changedCount(int count) {
    return '已更改：$count';
  }

  @override
  String unchangedCount(int count) {
    return '未更改：$count';
  }

  @override
  String collisionsCount(int count) {
    return '重复：$count';
  }

  @override
  String rowNumber(int row) {
    return '第 $row 行';
  }

  @override
  String duplicateRows(String rows) {
    return '第 $rows 行的拟用文件名重复';
  }

  @override
  String get errorNoFilenames => '请至少输入一个文件名。';

  @override
  String get errorTooManyCharacters => '输入不能超过 50,000 个字符。';

  @override
  String get errorTooManyFilenames => '输入的文件名不能超过 500 个。';

  @override
  String get errorNoRule => '请至少添加一条更改规则。';

  @override
  String get errorForbiddenCharacter => '名称和规则不能包含控制字符、/ 或 \\。';

  @override
  String get errorEmptyProposedName => '规则生成了空文件名。';

  @override
  String get errorProposedNameTooLong => '拟用文件名超过 255 个 Unicode 字符。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '文件名重命名预览指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '显示一组文件名在查找替换、添加前缀和后缀后的样子，并标出会变得完全相同的拟用文件名；不会打开、重命名或以其他方式访问任何文件。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '1. 在“当前文件名”中每行输入或粘贴一个名称。空行会被忽略，首尾空格会被去除。\n2. 按需填写“查找文本”“替换为”“前缀”和“后缀”。查找区分大小写；留空则只添加前缀或后缀。\n3. 开启“仅应用于文件名主体”时，最后一个点之后的扩展名保持不变；关闭则修改整个名称。\n4. 点按“预览更改”。“清除输入”会清空所有字段和预览。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '“已更改”“未更改”和“重复”汇总整个列表。每一行显示行号、原始名称，以及箭头后的拟用文件名。规则的执行顺序是：先替换所有查找文本，再添加前缀，最后添加后缀。拟用文件名完全相同时，每个相关行都会标出重复的行号。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '当前文件名：photo 1.jpg, photo 2.jpg, photo 3.jpg\n查找文本：photo · 替换为：trip · 后缀：_web · 仅应用于文件名主体：开启\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\n已更改：3 · 未更改：0 · 重复：0';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '请输入 1 到 500 个文件名，总计不超过 50,000 个字符，并至少设置一项规则：与“替换为”不同的“查找文本”、前缀或后缀。名称和规则不能包含控制字符、/ 或 \\。规则不能生成空名称或超过 255 个 Unicode 字符的名称。仅应用于主体时，位于开头或结尾的点不视为扩展名分隔符。重复按区分大小写的完全一致判断，应用不检查任何操作系统的文件名规则。出错后，上一次有效预览仍保留在屏幕上。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '最近的文件名、规则和预览结果只保存在此设备上，下次打开应用时会恢复；点按“清除输入”即可删除。应用不会读取、重命名或保存文件，不会自动读取剪贴板，也不需要存储权限或账户；应用本身不会向服务器发送任何内容。只有当您点按“复制结果”把文本放入剪贴板，或点按“分享结果”把包含文件名的文本交给您在系统分享面板中选择的应用时，预览才会离开本应用；之后文本发往何处由该应用决定。您选择的语言和外观也会保存在此设备上。屏幕底部的标准 AdMob 横幅广告是应用中唯一使用网络的部分。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '结果已复制';

  @override
  String get tryExample => '试用示例';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '文件名更改预览';

  @override
  String get appDescription => '无需访问文件即可预览文件名更改并发现重复结果。';

  @override
  String get languageMenuTooltip => '选择语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appearanceTooltip => '选择外观';

  @override
  String get appearanceMaterial => '质感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get purpose => '无需访问文件或重命名即可预览结果。每个非空行输入一个文件名。';

  @override
  String get currentFilenames => '当前文件名';

  @override
  String get filenamesHint => '照片 1.jpg\n照片 2.jpg';

  @override
  String get findText => '查找文本';

  @override
  String get replaceWith => '替换为';

  @override
  String get prefix => '前缀';

  @override
  String get suffix => '后缀';

  @override
  String get stemOnly => '仅应用于文件名主体';

  @override
  String get previewChanges => '预览更改';

  @override
  String get clearInput => '清除输入';

  @override
  String get previewResults => '预览结果';

  @override
  String changedCount(int count) {
    return '已更改：$count';
  }

  @override
  String unchangedCount(int count) {
    return '未更改：$count';
  }

  @override
  String collisionsCount(int count) {
    return '重复：$count';
  }

  @override
  String rowNumber(int row) {
    return '第 $row 行';
  }

  @override
  String duplicateRows(String rows) {
    return '第 $rows 行的拟用文件名重复';
  }

  @override
  String get errorNoFilenames => '请至少输入一个文件名。';

  @override
  String get errorTooManyCharacters => '输入不能超过 50,000 个字符。';

  @override
  String get errorTooManyFilenames => '输入的文件名不能超过 500 个。';

  @override
  String get errorNoRule => '请至少添加一条更改规则。';

  @override
  String get errorForbiddenCharacter => '名称和规则不能包含控制字符、/ 或 \\。';

  @override
  String get errorEmptyProposedName => '规则生成了空文件名。';

  @override
  String get errorProposedNameTooLong => '拟用文件名超过 255 个 Unicode 字符。';

  @override
  String get helpTooltip => '帮助与指南';

  @override
  String get helpTitle => '文件名重命名预览指南';

  @override
  String get helpProblemSolvedTitle => '解决的问题';

  @override
  String get helpProblemSolvedContent =>
      '显示一组文件名在查找替换、添加前缀和后缀后的样子，并标出会变得完全相同的拟用文件名；不会打开、重命名或以其他方式访问任何文件。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '1. 在“当前文件名”中每行输入或粘贴一个名称。空行会被忽略，首尾空格会被去除。\n2. 按需填写“查找文本”“替换为”“前缀”和“后缀”。查找区分大小写；留空则只添加前缀或后缀。\n3. 开启“仅应用于文件名主体”时，最后一个点之后的扩展名保持不变；关闭则修改整个名称。\n4. 点按“预览更改”。“清除输入”会清空所有字段和预览。';

  @override
  String get helpReadingResultsTitle => '查看结果';

  @override
  String get helpReadingResultsContent =>
      '“已更改”“未更改”和“重复”汇总整个列表。每一行显示行号、原始名称，以及箭头后的拟用文件名。规则的执行顺序是：先替换所有查找文本，再添加前缀，最后添加后缀。拟用文件名完全相同时，每个相关行都会标出重复的行号。';

  @override
  String get helpExampleTitle => '示例';

  @override
  String get helpExampleContent =>
      '当前文件名：photo 1.jpg, photo 2.jpg, photo 3.jpg\n查找文本：photo · 替换为：trip · 后缀：_web · 仅应用于文件名主体：开启\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\n已更改：3 · 未更改：0 · 重复：0';

  @override
  String get helpLimitsTitle => '验证与限制';

  @override
  String get helpLimitsContent =>
      '请输入 1 到 500 个文件名，总计不超过 50,000 个字符，并至少设置一项规则：与“替换为”不同的“查找文本”、前缀或后缀。名称和规则不能包含控制字符、/ 或 \\。规则不能生成空名称或超过 255 个 Unicode 字符的名称。仅应用于主体时，位于开头或结尾的点不视为扩展名分隔符。重复按区分大小写的完全一致判断，应用不检查任何操作系统的文件名规则。出错后，上一次有效预览仍保留在屏幕上。';

  @override
  String get helpDataAndPrivacyTitle => '本地数据与广告';

  @override
  String get helpDataAndPrivacyContent =>
      '最近的文件名、规则和预览结果只保存在此设备上，下次打开应用时会恢复；点按“清除输入”即可删除。应用不会读取、重命名或保存文件，不会自动读取剪贴板，也不需要存储权限或账户；应用本身不会向服务器发送任何内容。只有当您点按“复制结果”把文本放入剪贴板，或点按“分享结果”把包含文件名的文本交给您在系统分享面板中选择的应用时，预览才会离开本应用；之后文本发往何处由该应用决定。您选择的语言和外观也会保存在此设备上。屏幕底部的标准 AdMob 横幅广告是应用中唯一使用网络的部分。';

  @override
  String get adPrivacyOptions => '广告隐私选项';

  @override
  String get adPrivacyError => '暂时无法打开隐私选项，请稍后重试。';

  @override
  String get copyResultTooltip => '复制结果';

  @override
  String get shareResultTooltip => '分享结果';

  @override
  String get resultCopied => '结果已复制';

  @override
  String get tryExample => '试用示例';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '檔名變更預覽';

  @override
  String get appDescription => '無需存取檔案即可預覽檔名變更並找出重複結果。';

  @override
  String get languageMenuTooltip => '選擇語言';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get appearanceTooltip => '選擇外觀';

  @override
  String get appearanceMaterial => '質感';

  @override
  String get appearanceFlat => '扁平';

  @override
  String get appearanceSoft => '柔和';

  @override
  String get purpose => '無需存取檔案或重新命名即可預覽結果。每個非空白行輸入一個檔名。';

  @override
  String get currentFilenames => '目前檔名';

  @override
  String get filenamesHint => '照片 1.jpg\n照片 2.jpg';

  @override
  String get findText => '尋找文字';

  @override
  String get replaceWith => '取代為';

  @override
  String get prefix => '前綴';

  @override
  String get suffix => '後綴';

  @override
  String get stemOnly => '僅套用至檔名主體';

  @override
  String get previewChanges => '預覽變更';

  @override
  String get clearInput => '清除輸入';

  @override
  String get previewResults => '預覽結果';

  @override
  String changedCount(int count) {
    return '已變更：$count';
  }

  @override
  String unchangedCount(int count) {
    return '未變更：$count';
  }

  @override
  String collisionsCount(int count) {
    return '重複：$count';
  }

  @override
  String rowNumber(int row) {
    return '第 $row 行';
  }

  @override
  String duplicateRows(String rows) {
    return '第 $rows 行的建議檔名重複';
  }

  @override
  String get errorNoFilenames => '請至少輸入一個檔名。';

  @override
  String get errorTooManyCharacters => '輸入不可超過 50,000 個字元。';

  @override
  String get errorTooManyFilenames => '輸入的檔名不可超過 500 個。';

  @override
  String get errorNoRule => '請至少新增一項變更規則。';

  @override
  String get errorForbiddenCharacter => '名稱和規則不可包含控制字元、/ 或 \\。';

  @override
  String get errorEmptyProposedName => '規則產生了空白檔名。';

  @override
  String get errorProposedNameTooLong => '建議檔名超過 255 個 Unicode 字元。';

  @override
  String get helpTooltip => '說明與指南';

  @override
  String get helpTitle => '檔名批次修改預覽指南';

  @override
  String get helpProblemSolvedTitle => '解決的問題';

  @override
  String get helpProblemSolvedContent =>
      '顯示一組檔名在尋找取代、加上前綴和後綴後的樣子，並標出會變得完全相同的建議檔名；不會開啟、重新命名或以其他方式存取任何檔案。';

  @override
  String get helpHowToUseTitle => '使用方法';

  @override
  String get helpHowToUseContent =>
      '1. 在「目前檔名」中每行輸入或貼上一個名稱。空白行會被忽略，前後空格會被移除。\n2. 視需要填寫「尋找文字」「取代為」「前綴」和「後綴」。尋找會區分大小寫；留空則只加上前綴或後綴。\n3. 開啟「僅套用至檔名主體」時，最後一個點之後的副檔名保持不變；關閉則修改整個名稱。\n4. 輕觸「預覽變更」。「清除輸入」會清空所有欄位和預覽。';

  @override
  String get helpReadingResultsTitle => '查看結果';

  @override
  String get helpReadingResultsContent =>
      '「已變更」「未變更」和「重複」彙總整份清單。每一行顯示行號、原始名稱，以及箭頭後的建議檔名。規則的執行順序是：先取代所有尋找文字，再加上前綴，最後加上後綴。建議檔名完全相同時，每個相關行都會標示重複的行號。';

  @override
  String get helpExampleTitle => '範例';

  @override
  String get helpExampleContent =>
      '目前檔名：photo 1.jpg, photo 2.jpg, photo 3.jpg\n尋找文字：photo · 取代為：trip · 後綴：_web · 僅套用至檔名主體：開啟\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\n已變更：3 · 未變更：0 · 重複：0';

  @override
  String get helpLimitsTitle => '驗證與限制';

  @override
  String get helpLimitsContent =>
      '請輸入 1 到 500 個檔名，總計不超過 50,000 個字元，並至少設定一項規則：與「取代為」不同的「尋找文字」、前綴或後綴。名稱和規則不可包含控制字元、/ 或 \\。規則不可產生空白名稱或超過 255 個 Unicode 字元的名稱。僅套用至主體時，位於開頭或結尾的點不視為副檔名分隔符號。重複以區分大小寫的完全一致判斷，App 不檢查任何作業系統的檔名規則。出錯後，上一次有效預覽仍會保留在畫面上。';

  @override
  String get helpDataAndPrivacyTitle => '本機資料與廣告';

  @override
  String get helpDataAndPrivacyContent =>
      '最近的檔名、規則和預覽結果只儲存在此裝置上，下次開啟 App 時會還原；點按「清除輸入」即可刪除。App 不會讀取、重新命名或儲存檔案，不會自動讀取剪貼簿，也不需要儲存空間權限或帳戶；App 本身不會向伺服器傳送任何內容。只有當您點按「複製結果」把文字放入剪貼簿，或點按「分享結果」把包含檔名的文字交給您在系統分享面板中選擇的 App 時，預覽才會離開本 App；之後文字傳往何處由該 App 決定。您選擇的語言和外觀也會儲存在此裝置上。畫面底部的標準 AdMob 橫幅廣告是 App 中唯一使用網路的部分。';

  @override
  String get adPrivacyOptions => '廣告隱私選項';

  @override
  String get adPrivacyError => '暫時無法開啟隱私選項，請稍後再試。';

  @override
  String get copyResultTooltip => '複製結果';

  @override
  String get shareResultTooltip => '分享結果';

  @override
  String get resultCopied => '已複製結果';

  @override
  String get tryExample => '試用範例';
}
