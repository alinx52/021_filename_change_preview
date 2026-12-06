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
}
