import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';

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
  late final TextEditingController _bodyController;
  Timer? _debounce;
  bool _hasContent = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _bodyController = TextEditingController(text: widget.existing?.body ?? '');
    _hasContent = _titleController.text.isNotEmpty || _bodyController.text.isNotEmpty;
    _persisted = widget.existing != null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final body = _bodyController.text;
    final hasContent = title.isNotEmpty || body.isNotEmpty;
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: TextField(
                  controller: _bodyController,
                  onChanged: (_) => _scheduleSave(),
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: const InputDecoration(
                    hintText: 'Start writing...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
