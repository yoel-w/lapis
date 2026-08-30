import 'dart:async';

import 'package:code_text_field/code_text_field.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import '../utils/code_languages.dart';

class CodeEditorScreen extends StatefulWidget {
  const CodeEditorScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final CodeEntry? existing;

  @override
  State<CodeEditorScreen> createState() => _CodeEditorScreenState();
}

class _CodeEditorScreenState extends State<CodeEditorScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  late final CodeController _codeController;
  late CodeLanguage _language;
  Timer? _debounce;
  bool _hasContent = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _language = codeLanguageById(widget.existing?.language ?? 'plaintext');
    _codeController = CodeController(
      text: widget.existing?.body ?? '',
      language: _language.mode,
    );
    _codeController.addListener(_scheduleSave);
    _hasContent =
        _titleController.text.isNotEmpty || _codeController.text.isNotEmpty;
    _persisted = widget.existing != null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  void _changeLanguage(CodeLanguage language) {
    setState(() => _language = language);
    _codeController.language = language.mode;
    _scheduleSave();
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final body = _codeController.text;
    final hasContent = title.isNotEmpty || body.isNotEmpty;
    setState(() => _hasContent = hasContent);

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteCode(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertCode(
      CodeEntriesCompanion.insert(
        id: _id,
        title: Value(title),
        language: Value(_language.id),
        body: Value(body),
        updatedAt: DateTime.now(),
      ),
    );
    _persisted = true;
  }

  Future<bool> _handlePop() async {
    _debounce?.cancel();
    await _save();
    return true;
  }

  Future<void> _deleteAndClose() async {
    await widget.database.deleteCode(_id);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handlePop();
        if (!context.mounted) return;
        Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          actions: [
            PopupMenuButton<CodeLanguage>(
              key: const Key('code-language-menu'),
              initialValue: _language,
              onSelected: _changeLanguage,
              itemBuilder: (context) => [
                for (final language in codeLanguages)
                  PopupMenuItem(value: language, child: Text(language.label)),
              ],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Center(
                  child: Text(
                    _language.label,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
            if (widget.existing != null || _hasContent)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: _deleteAndClose,
              ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              child: TextField(
                key: const Key('code-title-field'),
                controller: _titleController,
                onChanged: (_) => _scheduleSave(),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 22),
                decoration: const InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: CodeTheme(
                data: CodeThemeData(styles: githubTheme),
                child: CodeField(
                  key: const Key('code-body-field'),
                  controller: _codeController,
                  expands: true,
                  padding: const EdgeInsets.only(right: 16, bottom: 16),
                  textStyle: const TextStyle(fontFamily: 'monospace', fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
