// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Предпросмотр имён файлов';

  @override
  String get appDescription =>
      'Проверяйте изменения имён и дубликаты без доступа к файлам.';

  @override
  String get languageMenuTooltip => 'Выбрать язык';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get appearanceTooltip => 'Выбрать оформление';

  @override
  String get appearanceMaterial => 'Материальное';

  @override
  String get appearanceFlat => 'Плоское';

  @override
  String get appearanceSoft => 'Мягкое';

  @override
  String get purpose =>
      'Просматривайте изменения без доступа к файлам и переименования. Введите одно имя в каждой непустой строке.';

  @override
  String get currentFilenames => 'Текущие имена файлов';

  @override
  String get filenamesHint => 'фото 1.jpg\nфото 2.jpg';

  @override
  String get findText => 'Найти текст';

  @override
  String get replaceWith => 'Заменить на';

  @override
  String get prefix => 'Префикс';

  @override
  String get suffix => 'Суффикс';

  @override
  String get stemOnly => 'Применить только к имени без расширения';

  @override
  String get previewChanges => 'Показать изменения';

  @override
  String get clearInput => 'Очистить ввод';

  @override
  String get previewResults => 'Результаты предпросмотра';

  @override
  String changedCount(int count) {
    return 'Изменено: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Без изменений: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Дубликаты: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Строка $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Предлагаемое имя повторяется в строках $rows';
  }

  @override
  String get errorNoFilenames => 'Введите хотя бы одно имя файла.';

  @override
  String get errorTooManyCharacters =>
      'Ввод не может превышать 50 000 символов.';

  @override
  String get errorTooManyFilenames => 'Введите не более 500 имён файлов.';

  @override
  String get errorNoRule => 'Добавьте хотя бы одно правило изменения.';

  @override
  String get errorForbiddenCharacter =>
      'Имена и правила не могут содержать управляющие символы, / или \\.';

  @override
  String get errorEmptyProposedName => 'Правило создаёт пустое имя файла.';

  @override
  String get errorProposedNameTooLong =>
      'Предлагаемое имя превышает 255 символов Unicode.';

  @override
  String get helpTooltip => 'Справка и руководство';

  @override
  String get helpTitle =>
      'Руководство по предварительному просмотру имен файлов';

  @override
  String get helpProblemSolvedTitle => 'Решаемая задача';

  @override
  String get helpProblemSolvedContent =>
      'Показывает, как будет выглядеть список имён файлов после поиска и замены, добавления префикса и суффикса, и отмечает предлагаемые имена, которые совпадут, — без открытия, переименования или иного доступа к файлам.';

  @override
  String get helpHowToUseTitle => 'Как использовать';

  @override
  String get helpHowToUseContent =>
      '1. Введите или вставьте имена в поле «Текущие имена файлов», по одному на строку. Пустые строки игнорируются, пробелы по краям удаляются.\n2. При необходимости заполните «Найти текст», «Заменить на», «Префикс» и «Суффикс». Поиск учитывает регистр; оставьте его пустым, чтобы только добавить префикс или суффикс.\n3. Когда включено «Применить только к имени без расширения», расширение после последней точки не меняется; выключите, чтобы менять всё имя.\n4. Нажмите «Показать изменения». «Очистить ввод» очищает все поля и убирает предпросмотр.';

  @override
  String get helpReadingResultsTitle => 'Чтение результатов';

  @override
  String get helpReadingResultsContent =>
      '«Изменено», «Без изменений» и «Дубликаты» подводят итог по списку. В каждой строке показаны её номер, исходное имя и после стрелки предлагаемое имя. Правила применяются в таком порядке: заменяются все вхождения искомого текста, затем добавляется префикс, затем суффикс. Если предлагаемые имена полностью совпадают, каждое из них помечается сообщением «Предлагаемое имя повторяется в строках» с номерами строк.';

  @override
  String get helpExampleTitle => 'Пример';

  @override
  String get helpExampleContent =>
      'Текущие имена файлов: photo 1.jpg, photo 2.jpg, photo 3.jpg\nНайти текст: photo · Заменить на: trip · Суффикс: _web · Применить только к имени без расширения: вкл.\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nИзменено: 3 · Без изменений: 0 · Дубликаты: 0';

  @override
  String get helpLimitsTitle => 'Проверка и ограничения';

  @override
  String get helpLimitsContent =>
      'Введите от 1 до 500 имён файлов, не более 50 000 символов, и задайте хотя бы одно правило: текст для поиска, отличающийся от текста замены, префикс или суффикс. Имена и правила не могут содержать управляющие символы, / или \\. Правило не может давать пустое имя или имя длиннее 255 символов Unicode. В режиме без расширения точка в начале или в конце имени не считается разделителем расширения. Дубликаты — это точные совпадения с учётом регистра; приложение не проверяет правила имён файлов какой-либо операционной системы. После ошибки последний верный предпросмотр остаётся на экране.';

  @override
  String get helpDataAndPrivacyTitle => 'Локальные данные и реклама';

  @override
  String get helpDataAndPrivacyContent =>
      'Последние имена файлов, правила и результат предпросмотра сохраняются только на этом устройстве и восстанавливаются при следующем запуске приложения; кнопка «Очистить ввод» удаляет их. Приложение не читает, не переименовывает и не сохраняет файлы, не читает буфер обмена само по себе и не требует доступа к хранилищу или аккаунта; само приложение ничего не отправляет на сервер. Результат предпросмотра покидает приложение, только когда вы нажимаете «Копировать результат», чтобы поместить его текст в буфер обмена, или «Поделиться результатом», чтобы передать его текст вместе с именами файлов приложению, выбранному в системном меню «Поделиться»; дальше это приложение само решает, куда попадёт текст.Выбранные язык и оформление также сохраняются на этом устройстве. Стандартный баннер AdMob внизу экрана — единственная часть приложения, использующая сеть.';

  @override
  String get adPrivacyOptions => 'Конфиденциальность рекламы';

  @override
  String get adPrivacyError =>
      'Настройки конфиденциальности недоступны. Повторите попытку позже.';

  @override
  String get copyResultTooltip => 'Копировать результат';

  @override
  String get shareResultTooltip => 'Поделиться результатом';

  @override
  String get resultCopied => 'Результат скопирован';

  @override
  String get tryExample => 'Попробовать пример';
}
