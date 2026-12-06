import 'package:filename_change_preview/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpAt(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width * 3, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

Future<void> _enterAndPreview(
  WidgetTester tester, {
  required String names,
  String find = '',
  String replace = '',
  String suffix = '',
  bool wholeName = false,
}) async {
  await tester.enterText(find_('filenames-input'), names);
  await tester.enterText(find_('find-input'), find);
  await tester.enterText(find_('replace-input'), replace);
  await tester.enterText(find_('suffix-input'), suffix);
  if (wholeName) {
    await tester.ensureVisible(find_('stem-only-switch'));
    await tester.pumpAndSettle();
    await tester.tap(find_('stem-only-switch'));
    await tester.pumpAndSettle();
  }
  await tester.ensureVisible(find_('preview-button'));
  await tester.pumpAndSettle();
  await tester.tap(find_('preview-button'));
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    120,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

Finder find_(String key) => find.byKey(ValueKey(key));

void main() {
  // Layout overflow on common narrow phones fails the test automatically.
  for (final width in [320.0, 360.0]) {
    testWidgets('first screen fits a $width dp wide phone', (tester) async {
      await _pumpAt(tester, width);
      expect(find.text('Preview changes'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('store screenshot result fits a $width dp wide phone', (
      tester,
    ) async {
      await _pumpAt(tester, width);
      await _enterAndPreview(
        tester,
        names: 'photo 1.jpg\nphoto 2.jpg\nphoto 3.jpg',
        find: 'photo',
        replace: 'trip',
        suffix: '_web',
      );
      final last = find.text('trip 3_web.jpg');
      await _scrollTo(tester, last);
      expect(find.text('Changed: 3'), findsOneWidget);
      expect(find.text('Collisions: 0'), findsOneWidget);
      expect(find.text('trip 1_web.jpg'), findsOneWidget);
      expect(last, findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('collision warnings fit a $width dp wide phone', (
      tester,
    ) async {
      await _pumpAt(tester, width);
      await _enterAndPreview(
        tester,
        names: 'a.txt\nb.txt',
        find: 'a',
        replace: 'b',
        wholeName: true,
      );
      final warning = find.text('Duplicate proposed name on rows 1, 2');
      // Scroll past row 2 so both rows and their warnings are built.
      await _scrollTo(tester, find.text('Row 2'));
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -200));
      await tester.pumpAndSettle();
      expect(warning, findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });
  }
}
