import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import '../models/list_item.dart';

class ListEditorScreen extends StatefulWidget {
  const ListEditorScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final ListEntry? existing;

  @override
  State<ListEditorScreen> createState() => _ListEditorScreenState();
}

class _ListEditorScreenState extends State<ListEditorScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  late final TextEditingController _newItemController;
  late List<ListItem> _items;
  final Map<String, TextEditingController> _itemControllers = {};
  Timer? _debounce;
  bool _hasContent = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _newItemController = TextEditingController();
    _items = widget.existing == null
        ? []
        : decodeListItems(widget.existing!.itemsJson);
    for (final item in _items) {
      _itemControllers[item.id] = TextEditingController(text: item.text);
    }
    _hasContent = _titleController.text.isNotEmpty || _items.isNotEmpty;
    _persisted = widget.existing != null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _newItemController.dispose();
    for (final controller in _itemControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final hasContent = title.isNotEmpty || _items.isNotEmpty;
    setState(() => _hasContent = hasContent);

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteList(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertList(
      ListEntriesCompanion.insert(
        id: _id,
        title: Value(title),
        itemsJson: Value(encodeListItems(_items)),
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
    await widget.database.deleteList(_id);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  void _addItem() {
    final text = _newItemController.text.trim();
    if (text.isEmpty) return;
    final item = ListItem(id: const Uuid().v4(), text: text);
    setState(() {
      _items = [..._items, item];
      _itemControllers[item.id] = TextEditingController(text: item.text);
      _newItemController.clear();
    });
    _scheduleSave();
  }

  void _toggleItem(String id, bool checked) {
    setState(() {
      _items = [
        for (final item in _items)
          if (item.id == id) item.copyWith(checked: checked) else item,
      ];
    });
    _scheduleSave();
  }

  void _renameItem(String id, String text) {
    _items = [
      for (final item in _items)
        if (item.id == id) item.copyWith(text: text) else item,
    ];
    _scheduleSave();
  }

  void _removeItem(String id) {
    setState(() {
      _items = _items.where((item) => item.id != id).toList();
      _itemControllers.remove(id)?.dispose();
    });
    _scheduleSave();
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
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              child: TextField(
                key: const Key('list-title-field'),
                controller: _titleController,
                onChanged: (_) => _scheduleSave(),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 22),
                decoration: const InputDecoration(
                  hintText: 'List title',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return _ListItemRow(
                    key: ValueKey(item.id),
                    checked: item.checked,
                    controller: _itemControllers[item.id]!,
                    onToggle: (checked) => _toggleItem(item.id, checked),
                    onChanged: (text) => _renameItem(item.id, text),
                    onRemove: () => _removeItem(item.id),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    Icon(Icons.add, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        key: const Key('list-new-item-field'),
                        controller: _newItemController,
                        decoration: const InputDecoration(
                          hintText: 'Add item',
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _addItem(),
                      ),
                    ),
                    IconButton(
                      key: const Key('list-add-item-button'),
                      icon: const Icon(Icons.arrow_upward_rounded),
                      onPressed: _addItem,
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

class _ListItemRow extends StatelessWidget {
  const _ListItemRow({
    super.key,
    required this.checked,
    required this.controller,
    required this.onToggle,
    required this.onChanged,
    required this.onRemove,
  });

  final bool checked;
  final TextEditingController controller;
  final ValueChanged<bool> onToggle;
  final ValueChanged<String> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Checkbox(
          value: checked,
          onChanged: (value) => onToggle(value ?? false),
        ),
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            style: TextStyle(
              decoration: checked ? TextDecoration.lineThrough : null,
              color: checked ? scheme.onSurfaceVariant : null,
            ),
            decoration: const InputDecoration(border: InputBorder.none),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.close, size: 18),
          onPressed: onRemove,
        ),
      ],
    );
  }
}
