import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import '../utils/color_hex.dart';
import '../utils/quill_defaults.dart';
import '../widgets/font_color_control.dart';
import '../widgets/font_size_control.dart';

class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final NoteEntry? existing;

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  late final QuillController _bodyController;
  late final FocusNode _bodyFocusNode;
  late final ScrollController _bodyScrollController;
  Timer? _debounce;
  bool _hasContent = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _bodyController = QuillController(
      document: _initialDocument(widget.existing),
      selection: const TextSelection.collapsed(offset: 0),
    );
    _bodyFocusNode = FocusNode();
    _bodyScrollController = ScrollController();
    _bodyController.addListener(_scheduleSave);
    _hasContent = _titleController.text.isNotEmpty ||
        _bodyController.document.toPlainText().trim().isNotEmpty;
    _persisted = widget.existing != null;
  }

  static Document _initialDocument(NoteEntry? existing) {
    if (existing == null) return Document();
    // A note saved before rich text existed has the placeholder empty
    // delta but real plain-text content: build its document from that.
    if (existing.bodyDelta == emptyQuillDeltaJson && existing.body.isNotEmpty) {
      return Document.fromDelta(Delta()..insert('${existing.body}\n'));
    }
    return Document.fromJson(jsonDecode(existing.bodyDelta) as List);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _bodyController.removeListener(_scheduleSave);
    _bodyController.dispose();
    _bodyFocusNode.dispose();
    _bodyScrollController.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final plainBody = _bodyController.document.toPlainText().trimRight();
    final hasContent = title.isNotEmpty || plainBody.isNotEmpty;
    setState(() => _hasContent = hasContent);

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteNote(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertNote(
      NoteEntriesCompanion.insert(
        id: _id,
        typeId: const Value('notes'),
        title: Value(title),
        body: Value(plainBody),
        bodyDelta: Value(jsonEncode(_bodyController.document.toDelta().toJson())),
        updatedAt: DateTime.now(),
      ),
    );
    _persisted = true;
  }

  double _currentSelectionFontSize() {
    final raw = _bodyController.getSelectionStyle().attributes[Attribute.size.key]?.value;
    if (raw is num) return raw.toDouble();
    if (raw is String) return double.tryParse(raw) ?? 16.0;
    return 16.0;
  }

  void _onFontSizeChanged(double newSize) {
    final attribute = Attribute.fromKeyValue('size', newSize.round().toString());
    if (attribute != null) {
      _bodyController.formatSelection(attribute);
    }
  }

  Color? _currentSelectionColor() {
    final raw = _bodyController.getSelectionStyle().attributes[Attribute.color.key]?.value;
    return colorFromHex(raw as String?);
  }

  void _onFontColorChanged(Color? newColor) {
    final attribute = Attribute.fromKeyValue(
      'color',
      newColor == null ? null : colorToHex(newColor),
    );
    if (attribute != null) {
      _bodyController.formatSelection(attribute);
    }
  }

  Future<bool> _handlePop() async {
    _debounce?.cancel();
    await _save();
    return true;
  }

  Future<void> _deleteAndClose() async {
    await widget.database.deleteNote(_id);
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
            if (widget.existing != null || _hasContent)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: _deleteAndClose,
              ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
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
              const SizedBox(height: 12),
              Expanded(
                child: QuillEditor.basic(
                  controller: _bodyController,
                  focusNode: _bodyFocusNode,
                  scrollController: _bodyScrollController,
                  config: const QuillEditorConfig(
                    expands: true,
                    scrollable: true,
                    padding: EdgeInsets.zero,
                    placeholder: 'Start writing...',
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
            ),
            child: AnimatedBuilder(
              animation: _bodyController,
              builder: (context, _) => Row(
                children: [
                  FontSizeControl(
                    value: _currentSelectionFontSize(),
                    onChanged: _onFontSizeChanged,
                  ),
                  const SizedBox(width: 10),
                  FontColorControl(
                    database: widget.database,
                    value: _currentSelectionColor(),
                    onChanged: _onFontColorChanged,
                  ),
                  // More tool icons go here.
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
