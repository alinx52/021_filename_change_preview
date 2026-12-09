import 'dart:convert';
import 'dart:io';

import 'package:filename_change_preview/app.dart';
import 'package:filename_change_preview/filename_preview.dart';
import 'package:filename_change_preview/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _helpKeys = [
  'helpProblemSolvedContent',
  'helpHowToUseContent',
  'helpReadingResultsContent',
  'helpExampleContent',
  'helpLimitsContent',
  'helpDataAndPrivacyContent',
];

Map<String, dynamic> _arb(String locale) =>
    jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
        as Map<String, dynamic>;

List<String> _arbLocales() =>
    Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((name) => name.startsWith('app_') && name.endsWith('.arb'))
        .map((name) => name.substring(4, name.length - 4))
        .toList()
      ..sort();

void main() {
  test('help no longer describes features the app does not have', () {
    final en = _arb('en');
    final help = _helpKeys.map((k) => en[k] as String).join('\n');
    for (final removed in [
      'numbering',
      'case transform',
      'instantly',
      'side-by-side',
      '2026_',
      'photo_1',
    ]) {
      expect(help, isNot(contains(removed)), reason: removed);
    }
    for (final locale in _arbLocales()) {
      final arb = _arb(locale);
      for (final key in _helpKeys) {
        final value = arb[key] as String;
        expect(value, isNot(contains('2026_')), reason: '$locale $key');
        if (locale != 'en') {
          expect(value, isNot(en[key]), reason: '$locale $key is English');
        }
      }
    }
  });

  test('share action exists only because the approved spec permits it', () {
    // ResultActions hands the preview, including filenames, to the system
    // share sheet. That export is allowed only while app_spec.json explicitly
    // permits data to leave the device on a user tap of copy or share.
    final spec = jsonDecode(
      File('app_spec.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    const permission =
        'data leaves the device only when the user taps copy or share on a '
        'result';
    expect(spec['requirements'] as String, contains(permission));
    expect(
      (spec['planning'] as Map<String, dynamic>)['privacy'] as String,
      contains(permission),
    );
    final actions = File('lib/task_actions.dart').readAsStringSync();
    // The only share call is the tap handler, and it sends text only.
    expect('SharePlus.instance.share('.allMatches(actions), hasLength(1));
    expect(actions, contains('ShareParams(text: text)'));
    expect(actions, contains('enabled ? () => unawaited(_share()) : null'));
  });

  test('privacy help discloses that copy and share move the preview out', () {
    final en = _arb('en');
    final privacy = en['helpDataAndPrivacyContent'] as String;
    // The share action hands filenames to another app, so an absolute
    // "nothing is sent" claim would be false.
    expect(privacy, isNot(contains('nothing is sent')));
    expect(privacy, contains('the app itself sends nothing to a server'));
    expect(privacy, contains('including the filenames'));
    expect(privacy, contains('system share sheet'));
    for (final locale in _arbLocales()) {
      final arb = _arb(locale);
      final value = arb['helpDataAndPrivacyContent'] as String;
      expect(
        value,
        contains(arb['shareResultTooltip'] as String),
        reason: '$locale privacy help must name the share action',
      );
      expect(
        value,
        contains(arb['copyResultTooltip'] as String),
        reason: '$locale privacy help must name the copy action',
      );
    }
  });

  testWidgets('help example matches the preview logic in every locale', (
    tester,
  ) async {
    final preview = buildFilenamePreview(
      input: 'photo 1.jpg\nphoto 2.jpg\nphoto 3.jpg',
      find: 'photo',
      replace: 'trip',
      prefix: '',
      suffix: '_web',
      stemOnly: true,
    );
    for (final locale in AppLocalizations.supportedLocales) {
      late AppLocalizations l10n;
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              l10n = AppLocalizations.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final example = l10n.helpExampleContent;
      for (final change in preview.changes) {
        expect(example, contains(change.original), reason: '$locale');
        expect(example, contains(change.proposed), reason: '$locale');
      }
      expect(
        example,
        contains(l10n.changedCount(preview.changedCount)),
        reason: '$locale',
      );
      expect(
        example,
        contains(l10n.unchangedCount(preview.unchangedCount)),
        reason: '$locale',
      );
      expect(
        example,
        contains(l10n.collisionsCount(preview.collisionCount)),
        reason: '$locale',
      );
    }
  });

  testWidgets('filenames and rules stay left-to-right in Arabic', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 4800);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('filenames-input')),
      'a.txt\nb.txt',
    );
    await tester.enterText(find.byKey(const ValueKey('find-input')), 'a');
    await tester.enterText(find.byKey(const ValueKey('replace-input')), 'b');
    await tester.tap(find.byKey(const ValueKey('stem-only-switch')));
    await tester.tap(find.byKey(const ValueKey('preview-button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('language')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('locale-ar')));
    await tester.tap(find.byKey(const ValueKey('locale-ar')));
    await tester.pumpAndSettle();

    for (final key in [
      'filenames-input',
      'find-input',
      'replace-input',
      'prefix-input',
      'suffix-input',
    ]) {
      final field = tester.widget<TextField>(find.byKey(ValueKey(key)));
      expect(field.textDirection, TextDirection.ltr, reason: key);
      expect(field.textAlign, TextAlign.right, reason: key);
    }
    for (final name in ['a.txt', 'b.txt']) {
      for (final text in tester.widgetList<Text>(find.text(name))) {
        expect(text.textDirection, TextDirection.ltr, reason: name);
      }
    }
    expect(
      find.text('الاسم المقترح مكرر في الأسطر \u20661, 2\u2069'),
      findsNWidgets(2),
    );
  });

  test('oversized replacement is rejected before the expansion is built', () {
    // 250 matches of a 4,000,000-character replacement would need a
    // 1,000,000,000-unit string if built before the 255 code point check.
    final stopwatch = Stopwatch()..start();
    expect(
      () => buildFilenamePreview(
        input: '${'a' * 250}.txt',
        find: 'a',
        replace: 'b' * 4000000,
        prefix: '',
        suffix: '',
        stemOnly: true,
      ),
      throwsA(
        isA<PreviewValidationException>().having(
          (e) => e.error,
          'error',
          PreviewError.proposedNameTooLong,
        ),
      ),
    );
    expect(stopwatch.elapsed, lessThan(const Duration(seconds: 2)));
  });

  test('the early length check still counts code points, not units', () {
    // 255 emoji are 510 UTF-16 units but exactly 255 code points.
    final preview = buildFilenamePreview(
      input: 'x.txt',
      find: 'x',
      replace: '😀' * 251,
      prefix: '',
      suffix: '',
      stemOnly: true,
    );
    expect(preview.changes.single.proposed.runes.length, 255);
    expect(
      () => buildFilenamePreview(
        input: 'x.txt',
        find: 'x',
        replace: '😀' * 252,
        prefix: '',
        suffix: '',
        stemOnly: true,
      ),
      throwsA(
        isA<PreviewValidationException>().having(
          (e) => e.error,
          'error',
          PreviewError.proposedNameTooLong,
        ),
      ),
    );
  });
}
