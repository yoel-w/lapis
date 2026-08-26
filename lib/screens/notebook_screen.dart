import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import 'notebook_page_editor_screen.dart';

class NotebookScreen extends StatefulWidget {
  const NotebookScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final NotebookEntry? existing;

  @override
  State<NotebookScreen> createState() => _NotebookScreenState();
}

class _NotebookScreenState extends State<NotebookScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  late final Stream<List<NotebookPage>> _pagesStream;
  Timer? _debounce;
  bool _persisted = false;
  bool _hasPages = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _pagesStream = widget.database.watchAllNotebookPages();
    _persisted = widget.existing != null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final hasContent = title.isNotEmpty || _hasPages;

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteNotebook(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertNotebook(
      NotebookEntriesCompanion.insert(
        id: _id,
        title: Value(title),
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
    await widget.database.deleteNotebook(_id);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _addPage(List<NotebookPage> currentPages) async {
    if (!_persisted) {
      await _save();
    }
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotebookPageEditorScreen(
          database: widget.database,
          notebookId: _id,
          position: currentPages.length,
        ),
      ),
    );
  }

  void _openPage(NotebookPage page) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotebookPageEditorScreen(
          database: widget.database,
          notebookId: _id,
          existing: page,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<NotebookPage>>(
      stream: _pagesStream,
      builder: (context, snapshot) {
        final pages = (snapshot.data ?? const <NotebookPage>[])
            .where((page) => page.notebookId == _id)
            .toList();
        _hasPages = pages.isNotEmpty;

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
                key: const Key('notebook-title-field'),
                controller: _titleController,
                onChanged: (_) => _scheduleSave(),
                decoration: const InputDecoration(
                  hintText: 'Notebook title',
                  border: InputBorder.none,
                ),
              ),
              actions: [
                if (widget.existing != null || _persisted)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _deleteAndClose,
                  ),
              ],
            ),
            body: pages.isEmpty
                ? Center(
                    child: Text(
                      'No pages yet',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 80),
                    itemCount: pages.length,
                    itemBuilder: (context, index) {
                      final page = pages[index];
                      return ListTile(
                        title: Text(
                          page.title.isEmpty ? 'Untitled page' : page.title,
                        ),
                        subtitle: page.body.isEmpty
                            ? null
                            : Text(
                                page.body,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        leading: Text('${index + 1}'),
                        onTap: () => _openPage(page),
                      );
                    },
                  ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _addPage(pages),
              child: const Icon(Icons.add),
            ),
          ),
        );
      },
    );
  }
}
