import 'package:filename_change_preview/app.dart';
import 'package:filename_change_preview/l10n/app_localizations.dart';
import 'package:filename_change_preview/session_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

Finder _key(String key) => find.byKey(ValueKey(key));

String _field(WidgetTester tester, String key) =>
    tester.widget<TextField>(_key(key)).controller!.text;

Future<void> _launch(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 4800);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

Future<void> _relaunch(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

void main() {
  late List<MethodCall> platformCalls;
  final en = lookupAppLocalizations(const Locale('en'));

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    platformCalls = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          platformCalls.add(call);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Iterable<MethodCall> haptics() =>
      platformCalls.where((call) => call.method == 'HapticFeedback.vibrate');

  testWidgets('try example fills the HelpPage example and shows its result', (
    tester,
  ) async {
    await _launch(tester);
    expect(_key('try-example'), findsOneWidget);
    expect(_key('clear-button'), findsNothing);

    await tester.tap(_key('try-example'));
    await tester.pumpAndSettle();

    expect(
      _field(tester, 'filenames-input'),
      'photo 1.jpg\nphoto 2.jpg\nphoto 3.jpg',
    );
    expect(_field(tester, 'find-input'), 'photo');
    expect(_field(tester, 'replace-input'), 'trip');
    expect(_field(tester, 'prefix-input'), '');
    expect(_field(tester, 'suffix-input'), '_web');
    expect(
      tester.widget<SwitchListTile>(_key('stem-only-switch')).value,
      isTrue,
    );
    for (final name in ['trip 1_web.jpg', 'trip 2_web.jpg', 'trip 3_web.jpg']) {
      expect(en.helpExampleContent, contains(name));
      expect(find.text(name), findsOneWidget);
    }
    expect(find.text('Changed: 3'), findsOneWidget);
    expect(find.text('Collisions: 0'), findsOneWidget);
    expect(_key('try-example'), findsNothing);
    expect(_key('clear-button'), findsOneWidget);
  });

  testWidgets('try example hides once the user types and returns on clear', (
    tester,
  ) async {
    await _launch(tester);
    await tester.enterText(_key('prefix-input'), 'x_');
    await tester.pump();
    expect(_key('try-example'), findsNothing);

    await tester.tap(_key('clear-button'));
    await tester.pumpAndSettle();
    expect(_key('try-example'), findsOneWidget);
  });

  testWidgets('copy puts the localized preview text on the clipboard', (
    tester,
  ) async {
    await _launch(tester);
    await tester.enterText(_key('filenames-input'), 'a.txt\nb.txt');
    await tester.enterText(_key('find-input'), 'a');
    await tester.enterText(_key('replace-input'), 'b');
    await tester.tap(_key('stem-only-switch'));
    await tester.tap(_key('preview-button'));
    await tester.pumpAndSettle();

    expect(_key('share-result'), findsOneWidget);
    await tester.tap(_key('copy-result'));
    await tester.pump();

    final copy = platformCalls.singleWhere(
      (call) => call.method == 'Clipboard.setData',
    );
    expect(
      (copy.arguments as Map)['text'],
      'Preview results\n'
      'Changed: 1\n'
      'Unchanged: 1\n'
      'Collisions: 1\n'
      '\n'
      'Row 1\n'
      'a.txt → b.txt\n'
      'Duplicate proposed name on rows 1, 2\n'
      '\n'
      'Row 2\n'
      'b.txt → b.txt\n'
      'Duplicate proposed name on rows 1, 2',
    );
    expect(find.text(en.resultCopied), findsOneWidget);
  });

  testWidgets('share hands the preview to the system only when tapped', (
    tester,
  ) async {
    const shareChannel = MethodChannel('dev.fluttercommunity.plus/share');
    final shareCalls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(shareChannel, (call) async {
          shareCalls.add(call);
          return 'dev.fluttercommunity.plus/share/unavailable';
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(shareChannel, null),
    );

    await _launch(tester);
    await tester.tap(_key('try-example'));
    await tester.pumpAndSettle();
    await _relaunch(tester);
    // Previewing and restoring the saved session never share anything.
    expect(shareCalls, isEmpty);

    await tester.tap(_key('share-result'));
    await tester.pumpAndSettle();
    await tester.tap(_key('copy-result'));
    await tester.pump();

    final copied =
        (platformCalls
                .singleWhere((call) => call.method == 'Clipboard.setData')
                .arguments
            as Map)['text'];
    expect(shareCalls, hasLength(1));
    expect(shareCalls.single.method, 'share');
    final shared = shareCalls.single.arguments as Map;
    expect(shared['text'], copied);
    // Share hands only the visible preview text to the app the user picks:
    // no files, URIs or other payload, and the app itself uploads nothing.
    expect(shared['uri'], isNull);
    expect((shared['paths'] as List?) ?? const [], isEmpty);
    expect(shared['subject'], isNull);
  });

  testWidgets('copy text follows the selected language', (tester) async {
    await _launch(tester);
    await tester.tap(_key('language'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(_key('locale-ko'));
    await tester.tap(_key('locale-ko'));
    await tester.pumpAndSettle();

    await tester.tap(_key('try-example'));
    await tester.pumpAndSettle();
    await tester.tap(_key('copy-result'));
    await tester.pump();

    final ko = lookupAppLocalizations(const Locale('ko'));
    final text =
        (platformCalls
                    .singleWhere((call) => call.method == 'Clipboard.setData')
                    .arguments
                as Map)['text']
            as String;
    expect(text, startsWith(ko.previewResults));
    expect(text, contains(ko.changedCount(3)));
    expect(text, contains(ko.rowNumber(1)));
    expect(text, contains('photo 1.jpg → trip 1_web.jpg'));
    expect(find.text(ko.resultCopied), findsOneWidget);
  });

  testWidgets('inputs and preview are restored after relaunch', (tester) async {
    await _launch(tester);
    await tester.enterText(_key('filenames-input'), 'report.pdf');
    await tester.enterText(_key('prefix-input'), 'final_');
    await tester.tap(_key('preview-button'));
    await tester.pumpAndSettle();
    // Edit after previewing; the debounced save keeps the latest field text.
    await tester.enterText(_key('suffix-input'), '_v2');
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('final_report.pdf'), findsOneWidget);

    await _relaunch(tester);

    expect(_field(tester, 'filenames-input'), 'report.pdf');
    expect(_field(tester, 'prefix-input'), 'final_');
    expect(_field(tester, 'suffix-input'), '_v2');
    expect(find.text('final_report.pdf'), findsOneWidget);
    expect(find.text('Changed: 1'), findsOneWidget);
    expect(_key('try-example'), findsNothing);
  });

  testWidgets('whole-name mode is restored with its preview', (tester) async {
    await _launch(tester);
    await tester.enterText(_key('filenames-input'), 'a.txt');
    await tester.enterText(_key('suffix-input'), '_x');
    await tester.tap(_key('stem-only-switch'));
    await tester.tap(_key('preview-button'));
    await tester.pumpAndSettle();
    expect(find.text('a.txt_x'), findsOneWidget);

    await _relaunch(tester);
    expect(
      tester.widget<SwitchListTile>(_key('stem-only-switch')).value,
      isFalse,
    );
    expect(find.text('a.txt_x'), findsOneWidget);
  });

  testWidgets('clear input removes the saved session', (tester) async {
    await _launch(tester);
    await tester.tap(_key('try-example'));
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNotNull);

    await tester.tap(_key('clear-button'));
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNull);

    await _relaunch(tester);
    expect(_field(tester, 'filenames-input'), '');
    expect(find.text('trip 1_web.jpg'), findsNothing);
    expect(_key('try-example'), findsOneWidget);
  });

  testWidgets('haptics mark choices, results and blocked previews', (
    tester,
  ) async {
    await _launch(tester);
    await tester.tap(_key('stem-only-switch'));
    await tester.pump();
    expect(haptics().map((call) => call.arguments), [
      'HapticFeedbackType.selectionClick',
    ]);

    platformCalls.clear();
    await tester.tap(_key('preview-button'));
    await tester.pump();
    expect(haptics().map((call) => call.arguments), [
      'HapticFeedbackType.heavyImpact',
    ]);

    platformCalls.clear();
    await tester.enterText(_key('filenames-input'), 'a.txt');
    await tester.enterText(_key('prefix-input'), 'x_');
    await tester.tap(_key('preview-button'));
    await tester.pump();
    expect(haptics().map((call) => call.arguments), [
      'HapticFeedbackType.mediumImpact',
    ]);
  });
}
