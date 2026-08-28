import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:scribble/scribble.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';

const _palette = <Color>[
  Colors.black,
  Color(0xFF3E63DD),
  Color(0xFFD64545),
  Color(0xFF2E9E5B),
  Color(0xFFE0902C),
];

class SketchEditorScreen extends StatefulWidget {
  const SketchEditorScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final SketchEntry? existing;

  @override
  State<SketchEditorScreen> createState() => _SketchEditorScreenState();
}

class _SketchEditorScreenState extends State<SketchEditorScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  late final ScribbleNotifier _notifier;
  Timer? _debounce;
  bool _hasContent = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _notifier = ScribbleNotifier(
      sketch: widget.existing == null
          ? null
          : Sketch.fromJson(jsonDecode(widget.existing!.sketchJson)),
    );
    _notifier.addListener(_scheduleSave);
    _hasContent = _titleController.text.isNotEmpty ||
        _notifier.currentSketch.lines.isNotEmpty;
    _persisted = widget.existing != null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _notifier.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final hasContent = title.isNotEmpty || _notifier.currentSketch.lines.isNotEmpty;
    setState(() => _hasContent = hasContent);

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteSketch(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertSketch(
      SketchEntriesCompanion.insert(
        id: _id,
        title: Value(title),
        sketchJson: Value(jsonEncode(_notifier.currentSketch.toJson())),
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
    await widget.database.deleteSketch(_id);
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
          title: TextField(
            key: const Key('sketch-title-field'),
            controller: _titleController,
            onChanged: (_) => _scheduleSave(),
            decoration: const InputDecoration(
              hintText: 'Sketch title',
              border: InputBorder.none,
            ),
          ),
          actions: [
            ValueListenableBuilder<ScribbleState>(
              valueListenable: _notifier,
              builder: (context, state, _) => IconButton(
                key: const Key('sketch-undo-button'),
                icon: const Icon(Icons.undo),
                onPressed: _notifier.canUndo ? _notifier.undo : null,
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
          children: [
            Expanded(
              child: Scribble(
                key: const Key('sketch-canvas'),
                notifier: _notifier,
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    for (final color in _palette)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () => _notifier.setColor(color),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                          ),
                        ),
                      ),
                    const Spacer(),
                    IconButton(
                      key: const Key('sketch-eraser-button'),
                      icon: const Icon(Icons.auto_fix_off_outlined),
                      onPressed: _notifier.setEraser,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
