import 'dart:async';

import 'help_page.dart';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ad_banner.dart';
import 'app_config.dart';
import 'app_haptics.dart';
import 'app_language_menu.dart';
import 'design_system.dart';
import 'filename_preview.dart';
import 'l10n/app_localizations.dart';
import 'session_store.dart';
import 'task_actions.dart';

/// Filenames and rules are technical text: lay them out left-to-right so
/// dots, digits and separators never reorder, while keeping them aligned with
/// the page's reading edge on RTL layouts.
TextAlign _technicalAlign(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl
    ? TextAlign.right
    : TextAlign.left;

/// Isolates a technical value (such as the row list `1, 2`) inside a
/// translated sentence on RTL pages so its numbers keep their order.
String _ltrValue(BuildContext context, String value) =>
    Directionality.of(context) == TextDirection.rtl
    ? '\u2066$value\u2069'
    : value;

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.locale,
    required this.onLocaleChanged,
    required this.designStyle,
    required this.onDesignStyleChanged,
  });

  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;
  final String designStyle;
  final ValueChanged<String> onDesignStyleChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _filenamesController = TextEditingController();
  final _findController = TextEditingController();
  final _replaceController = TextEditingController();
  final _prefixController = TextEditingController();
  final _suffixController = TextEditingController();
  bool _stemOnly = true;
  FilenamePreview? _preview;
  PreviewError? _error;

  /// The inputs that produced [_preview], kept so a relaunch can rebuild the
  /// same preview even if the fields were edited afterwards.
  Map<String, Object?>? _previewInputs;
  Timer? _saveTimer;
  bool _restoring = false;
  bool _pristine = true;

  List<TextEditingController> get _controllers => [
    _filenamesController,
    _findController,
    _replaceController,
    _prefixController,
    _suffixController,
  ];

  bool get _isPristine =>
      _preview == null &&
      _stemOnly &&
      _controllers.every((controller) => controller.text.isEmpty);

  @override
  void initState() {
    super.initState();
    for (final controller in _controllers) {
      controller.addListener(_onInputChanged);
    }
    unawaited(_restoreSession());
  }

  void _onInputChanged() {
    _syncPristine();
    if (_restoring) {
      return;
    }
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 500), _saveSession);
  }

  void _syncPristine() {
    final pristine = _isPristine;
    if (pristine != _pristine && mounted) {
      setState(() => _pristine = pristine);
    }
  }

  Map<String, Object?> _currentInputs() => {
    'filenames': _filenamesController.text,
    'find': _findController.text,
    'replace': _replaceController.text,
    'prefix': _prefixController.text,
    'suffix': _suffixController.text,
    'stemOnly': _stemOnly,
  };

  void _saveSession() {
    _saveTimer?.cancel();
    unawaited(
      AppSessionStore.save({
        'inputs': _currentInputs(),
        'preview': _previewInputs,
      }),
    );
  }

  Future<void> _restoreSession() async {
    final saved = await AppSessionStore.load();
    if (!mounted || saved == null || !_isPristine) {
      return;
    }
    final inputs = saved['inputs'];
    if (inputs is! Map) {
      return;
    }
    String text(Map<dynamic, dynamic> map, String key) {
      final value = map[key];
      return value is String ? value : '';
    }

    _restoring = true;
    _filenamesController.text = text(inputs, 'filenames');
    _findController.text = text(inputs, 'find');
    _replaceController.text = text(inputs, 'replace');
    _prefixController.text = text(inputs, 'prefix');
    _suffixController.text = text(inputs, 'suffix');
    _restoring = false;
    FilenamePreview? preview;
    Map<String, Object?>? previewInputs;
    final savedPreview = saved['preview'];
    if (savedPreview is Map) {
      try {
        preview = buildFilenamePreview(
          input: text(savedPreview, 'filenames'),
          find: text(savedPreview, 'find'),
          replace: text(savedPreview, 'replace'),
          prefix: text(savedPreview, 'prefix'),
          suffix: text(savedPreview, 'suffix'),
          stemOnly: savedPreview['stemOnly'] != false,
        );
        previewInputs = savedPreview.cast<String, Object?>();
      } on PreviewValidationException {
        preview = null;
      }
    }
    setState(() {
      _stemOnly = inputs['stemOnly'] != false;
      _preview = preview;
      _previewInputs = previewInputs;
      _pristine = _isPristine;
    });
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    _filenamesController.dispose();
    _findController.dispose();
    _replaceController.dispose();
    _prefixController.dispose();
    _suffixController.dispose();
    super.dispose();
  }

  void _previewChanges() {
    try {
      final preview = buildFilenamePreview(
        input: _filenamesController.text,
        find: _findController.text,
        replace: _replaceController.text,
        prefix: _prefixController.text,
        suffix: _suffixController.text,
        stemOnly: _stemOnly,
      );
      setState(() {
        _preview = preview;
        _previewInputs = _currentInputs();
        _error = null;
        _pristine = false;
      });
      AppHaptics.success();
      _saveSession();
    } on PreviewValidationException catch (exception) {
      setState(() => _error = exception.error);
      AppHaptics.error();
    }
  }

  void _tryExample() {
    _restoring = true;
    _filenamesController.text = 'photo 1.jpg\nphoto 2.jpg\nphoto 3.jpg';
    _findController.text = 'photo';
    _replaceController.text = 'trip';
    _prefixController.text = '';
    _suffixController.text = '_web';
    _restoring = false;
    _stemOnly = true;
    _previewChanges();
  }

  void _clear() {
    _filenamesController.clear();
    _findController.clear();
    _replaceController.clear();
    _prefixController.clear();
    _suffixController.clear();
    setState(() {
      _stemOnly = true;
      _preview = null;
      _previewInputs = null;
      _error = null;
      _pristine = true;
    });
    _saveTimer?.cancel();
    unawaited(AppSessionStore.clear());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle, overflow: TextOverflow.ellipsis),
        actions: [
          AppLanguageMenu(
            locale: widget.locale,
            onSelected: widget.onLocaleChanged,
            tooltip: l10n.languageMenuTooltip,
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAppearanceMenu(
                    selectedStyle: widget.designStyle,
                    onSelected: widget.onDesignStyleChanged,
                    tooltip: l10n.appearanceTooltip,
                    materialLabel: l10n.appearanceMaterial,
                    flatLabel: l10n.appearanceFlat,
                    softLabel: l10n.appearanceSoft,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.help_outline),
                    tooltip: AppLocalizations.of(context).helpTooltip,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const HelpPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),

                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {
                        unawaited(
                          launchUrl(
                            Uri.parse(privacyPolicyUrl),
                            mode: LaunchMode.externalApplication,
                          ),
                        );
                      },
                      icon: const Icon(Icons.privacy_tip_outlined, size: 19),
                      label: Text(
                        l10n.privacyPolicy,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Center(child: AdBanner()),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            Text(
              l10n.purpose,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('filenames-input'),
              controller: _filenamesController,
              textDirection: TextDirection.ltr,
              textAlign: _technicalAlign(context),
              minLines: 3,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: l10n.currentFilenames,
                hintText: l10n.filenamesHint,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _RuleField(
                    fieldKey: const ValueKey('find-input'),
                    controller: _findController,
                    label: l10n.findText,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _RuleField(
                    fieldKey: const ValueKey('replace-input'),
                    controller: _replaceController,
                    label: l10n.replaceWith,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _RuleField(
                    fieldKey: const ValueKey('prefix-input'),
                    controller: _prefixController,
                    label: l10n.prefix,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _RuleField(
                    fieldKey: const ValueKey('suffix-input'),
                    controller: _suffixController,
                    label: l10n.suffix,
                  ),
                ),
              ],
            ),
            SwitchListTile(
              key: const ValueKey('stem-only-switch'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.stemOnly),
              value: _stemOnly,
              onChanged: (value) {
                AppHaptics.selection();
                setState(() {
                  _stemOnly = value;
                  _pristine = _isPristine;
                });
                _saveSession();
              },
            ),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    key: const ValueKey('preview-button'),
                    onPressed: _previewChanges,
                    icon: const Icon(Icons.preview_outlined),
                    label: Text(l10n.previewChanges),
                  ),
                ),
                const SizedBox(width: 8),
                // Clear has nothing to remove on the empty first screen, so the
                // example takes its place until the user enters anything.
                if (_pristine)
                  TryExampleButton(onPressed: _tryExample)
                else
                  TextButton.icon(
                    key: const ValueKey('clear-button'),
                    onPressed: _clear,
                    icon: const Icon(Icons.clear),
                    label: Text(l10n.clearInput),
                  ),
              ],
            ),
            if (_error case final error?) ...[
              const SizedBox(height: 8),
              Text(
                _errorMessage(l10n, error),
                key: const ValueKey('validation-error'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_preview case final preview?) ...[
              const SizedBox(height: 16),
              _PreviewResults(preview: preview),
            ],
          ],
        ),
      ),
    );
  }
}

class _RuleField extends StatelessWidget {
  const _RuleField({
    required this.fieldKey,
    required this.controller,
    required this.label,
  });

  final Key fieldKey;
  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      key: fieldKey,
      controller: controller,
      textDirection: TextDirection.ltr,
      textAlign: _technicalAlign(context),
      decoration: InputDecoration(labelText: label),
    );
  }
}

class _PreviewResults extends StatelessWidget {
  const _PreviewResults({required this.preview});

  final FilenamePreview preview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.previewResults,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ResultActions(text: previewSummaryText(l10n, preview)),
          ],
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _CountChip(label: l10n.changedCount(preview.changedCount)),
            _CountChip(label: l10n.unchangedCount(preview.unchangedCount)),
            _CountChip(
              label: l10n.collisionsCount(preview.collisionCount),
              warning: preview.collisionCount > 0,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Card(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: preview.changes.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final change = preview.changes[index];
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.rowNumber(change.row),
                      style: Theme.of(context).textTheme.labelMedium
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      change.original,
                      textDirection: TextDirection.ltr,
                      textAlign: _technicalAlign(context),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            change.proposed,
                            textDirection: TextDirection.ltr,
                            textAlign: _technicalAlign(context),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    if (change.hasCollision) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 18,
                            color: colors.error,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l10n.duplicateRows(
                                _ltrValue(
                                  context,
                                  change.collisionRows.join(', '),
                                ),
                              ),
                              style: TextStyle(color: colors.error),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip({required this.label, this.warning = false});

  final String label;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: warning ? colors.errorContainer : colors.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label),
    );
  }
}

/// Plain-text form of a preview for copying or sharing: the counts, then each
/// row number with its original and proposed name and any duplicate warning.
String previewSummaryText(AppLocalizations l10n, FilenamePreview preview) {
  final lines = <String>[
    l10n.previewResults,
    l10n.changedCount(preview.changedCount),
    l10n.unchangedCount(preview.unchangedCount),
    l10n.collisionsCount(preview.collisionCount),
  ];
  for (final change in preview.changes) {
    lines
      ..add('')
      ..add(l10n.rowNumber(change.row))
      ..add('${change.original} \u2192 ${change.proposed}');
    if (change.hasCollision) {
      lines.add(l10n.duplicateRows(change.collisionRows.join(', ')));
    }
  }
  return lines.join('\n');
}

String _errorMessage(AppLocalizations l10n, PreviewError error) {
  return switch (error) {
    PreviewError.noFilenames => l10n.errorNoFilenames,
    PreviewError.tooManyCharacters => l10n.errorTooManyCharacters,
    PreviewError.tooManyFilenames => l10n.errorTooManyFilenames,
    PreviewError.noRule => l10n.errorNoRule,
    PreviewError.forbiddenCharacter => l10n.errorForbiddenCharacter,
    PreviewError.emptyProposedName => l10n.errorEmptyProposedName,
    PreviewError.proposedNameTooLong => l10n.errorProposedNameTooLong,
  };
}
