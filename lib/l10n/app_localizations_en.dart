// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Filename Change Preview';

  @override
  String get appDescription =>
      'Preview filename changes and detect duplicate results without accessing your files.';

  @override
  String get languageMenuTooltip => 'Choose language';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get appearanceTooltip => 'Choose appearance';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flat';

  @override
  String get appearanceSoft => 'Soft';

  @override
  String get purpose =>
      'Preview changes without accessing or renaming files. One filename per nonblank line.';

  @override
  String get currentFilenames => 'Current filenames';

  @override
  String get filenamesHint => 'photo 1.jpg\nphoto 2.jpg';

  @override
  String get findText => 'Find text';

  @override
  String get replaceWith => 'Replace with';

  @override
  String get prefix => 'Prefix';

  @override
  String get suffix => 'Suffix';

  @override
  String get stemOnly => 'Apply to name stem only';

  @override
  String get previewChanges => 'Preview changes';

  @override
  String get clearInput => 'Clear input';

  @override
  String get previewResults => 'Preview results';

  @override
  String changedCount(int count) {
    return 'Changed: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Unchanged: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Collisions: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Row $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Duplicate proposed name on rows $rows';
  }

  @override
  String get errorNoFilenames => 'Enter at least one filename.';

  @override
  String get errorTooManyCharacters => 'Input cannot exceed 50,000 characters.';

  @override
  String get errorTooManyFilenames => 'Enter no more than 500 filenames.';

  @override
  String get errorNoRule => 'Add at least one change rule.';

  @override
  String get errorForbiddenCharacter =>
      'Names and rules cannot contain control characters, /, or \\.';

  @override
  String get errorEmptyProposedName => 'A rule produces an empty filename.';

  @override
  String get errorProposedNameTooLong =>
      'A proposed filename exceeds 255 Unicode characters.';

  @override
  String get helpTooltip => 'Help & Guide';

  @override
  String get helpTitle => 'Filename Change Preview Guide';

  @override
  String get helpProblemSolvedTitle => 'Problem Solved';

  @override
  String get helpProblemSolvedContent =>
      'Shows how a list of filenames would look after a find-and-replace, a prefix and a suffix, and flags proposed names that would be identical, without opening, renaming or otherwise accessing any files.';

  @override
  String get helpHowToUseTitle => 'How to Use';

  @override
  String get helpHowToUseContent =>
      '1. Type or paste names in Current filenames, one per line. Blank lines are ignored and surrounding spaces are trimmed.\n2. Fill in any of Find text, Replace with, Prefix and Suffix. Find text is case-sensitive; leave it blank to only add a prefix or suffix.\n3. Keep Apply to name stem only on to leave the extension after the last dot unchanged, or turn it off to change the whole name.\n4. Tap Preview changes. Clear input empties every field and removes the preview.';

  @override
  String get helpReadingResultsTitle => 'Reading Results';

  @override
  String get helpReadingResultsContent =>
      'Changed, Unchanged and Collisions summarize the list. Each row shows its row number, the original name and, after the arrow, the proposed name. Rules run in this order: every occurrence of Find text is replaced, then Prefix is added, then Suffix. When proposed names are exactly the same, each of them is marked with Duplicate proposed name on rows followed by the row numbers.';

  @override
  String get helpExampleTitle => 'Example';

  @override
  String get helpExampleContent =>
      'Current filenames: photo 1.jpg, photo 2.jpg, photo 3.jpg\nFind text: photo · Replace with: trip · Suffix: _web · Apply to name stem only: on\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nChanged: 3 · Unchanged: 0 · Collisions: 0';

  @override
  String get helpLimitsTitle => 'Validation & Limitations';

  @override
  String get helpLimitsContent =>
      'Enter 1 to 500 filenames and no more than 50,000 characters, and set at least one rule: a Find text that differs from Replace with, a Prefix or a Suffix. Names and rules cannot contain control characters, / or \\. A rule cannot produce an empty name or a name longer than 255 Unicode characters. In stem-only mode, a dot that is the first or last character is not treated as an extension separator. Collisions are exact, case-sensitive matches; the app does not check any operating system\'s filename rules. After an error, the last valid preview stays on screen.';

  @override
  String get helpDataAndPrivacyTitle => 'Local Data & Ads';

  @override
  String get helpDataAndPrivacyContent =>
      'The latest filenames, rules and preview are saved only on this device and restored the next time you open the app; Clear input removes them. The app never reads, renames or saves files, does not read the clipboard on its own and needs no storage permission or account; the app itself sends nothing to a server. The preview leaves the app only when you tap Copy result, which puts its text on the clipboard, or Share result, which hands its text, including the filenames, to the app you pick in the system share sheet; that app then controls where the text goes. Your language and appearance choices are also saved on this device. A standard AdMob banner at the bottom of the screen is the only part of the app that uses the network.';

  @override
  String get adPrivacyOptions => 'Ad privacy options';

  @override
  String get adPrivacyError =>
      'Privacy options are unavailable. Please try again later.';

  @override
  String get copyResultTooltip => 'Copy result';

  @override
  String get shareResultTooltip => 'Share result';

  @override
  String get resultCopied => 'Result copied';

  @override
  String get tryExample => 'Try example';
}
