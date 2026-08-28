import 'dart:async';

import 'package:flutter/material.dart';

import '../data/database.dart';
import '../data/mock_data.dart';
import '../models/note.dart';
import '../widgets/note_tile.dart';
import '../widgets/type_rail.dart';
import 'code_editor_screen.dart';
import 'list_editor_screen.dart';
import 'note_editor_screen.dart';
import 'notebook_screen.dart';
import 'sketch_editor_screen.dart';
import 'voice_editor_screen.dart';

const _notesKindId = 'notes';
const _listsKindId = 'lists';
const _notebookKindId = 'notebook';
const _codeKindId = 'code';
const _sketchKindId = 'sketch';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.database});

  final AppDatabase database;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedTypeId = allNotesType.id;
  String _query = '';

  List<NoteEntry> _notes = const [];
  List<ListEntry> _lists = const [];
  List<NotebookEntry> _notebooks = const [];
  List<NotebookPage> _notebookPages = const [];
  List<CodeEntry> _code = const [];
  List<SketchEntry> _sketches = const [];
  List<VoiceEntry> _voiceNotes = const [];

  final List<StreamSubscription> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    _subscriptions.addAll([
      widget.database.watchAllNotes().listen((v) => setState(() => _notes = v)),
      widget.database.watchAllLists().listen((v) => setState(() => _lists = v)),
      widget.database
          .watchAllNotebooks()
          .listen((v) => setState(() => _notebooks = v)),
      widget.database
          .watchAllNotebookPages()
          .listen((v) => setState(() => _notebookPages = v)),
      widget.database.watchAllCode().listen((v) => setState(() => _code = v)),
      widget.database
          .watchAllSketches()
          .listen((v) => setState(() => _sketches = v)),
      widget.database
          .watchAllVoice()
          .listen((v) => setState(() => _voiceNotes = v)),
    ]);
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  void _openSettings() {
    // Placeholder: will open the settings screen later.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings — coming soon')),
    );
  }

  void _addTapped() {
    // Placeholder: reserved for a future custom-folder flow.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add — coming soon')),
    );
  }

  void _openNoteEditor({NoteEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NoteEditorScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _openListEditor({ListEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ListEditorScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _openNotebook({NotebookEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotebookScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _openCodeEditor({CodeEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CodeEditorScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _openSketchEditor({SketchEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SketchEditorScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _openVoiceEditor({VoiceEntry? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VoiceEditorScreen(
          database: widget.database,
          existing: existing,
        ),
      ),
    );
  }

  void _createTapped() {
    if (_selectedTypeId == allNotesType.id || _selectedTypeId == _notesKindId) {
      _openNoteEditor();
      return;
    }
    if (_selectedTypeId == _listsKindId) {
      _openListEditor();
      return;
    }
    if (_selectedTypeId == _notebookKindId) {
      _openNotebook();
      return;
    }
    if (_selectedTypeId == _codeKindId) {
      _openCodeEditor();
      return;
    }
    if (_selectedTypeId == _sketchKindId) {
      _openSketchEditor();
      return;
    }
    _openVoiceEditor();
  }

  void _noteTapped(Note note) {
    if (note.typeId == _notesKindId) {
      final entry = _notes.firstWhere((e) => e.id == note.id);
      _openNoteEditor(existing: entry);
      return;
    }
    if (note.typeId == _listsKindId) {
      final entry = _lists.firstWhere((e) => e.id == note.id);
      _openListEditor(existing: entry);
      return;
    }
    if (note.typeId == _notebookKindId) {
      final entry = _notebooks.firstWhere((e) => e.id == note.id);
      _openNotebook(existing: entry);
      return;
    }
    if (note.typeId == _codeKindId) {
      final entry = _code.firstWhere((e) => e.id == note.id);
      _openCodeEditor(existing: entry);
      return;
    }
    if (note.typeId == _sketchKindId) {
      final entry = _sketches.firstWhere((e) => e.id == note.id);
      _openSketchEditor(existing: entry);
      return;
    }
    final entry = _voiceNotes.firstWhere((e) => e.id == note.id);
    _openVoiceEditor(existing: entry);
  }

  @override
  Widget build(BuildContext context) {
    final allNotes = [
      ..._notes.map((e) => e.toNote()),
      ..._lists.map((e) => e.toNote()),
      ..._notebooks.map((e) => e.toNote(
            _notebookPages.where((page) => page.notebookId == e.id).toList(),
          )),
      ..._code.map((e) => e.toNote()),
      ..._sketches.map((e) => e.toNote()),
      ..._voiceNotes.map((e) => e.toNote()),
    ];

    final notes = filterAndSortNotes(
      notes: allNotes,
      typeId: _selectedTypeId,
      allTypeId: allNotesType.id,
      query: _query,
    );

    final selectedType = [allNotesType, ...mockNoteKinds].firstWhere(
      (t) => t.id == _selectedTypeId,
      orElse: () => allNotesType,
    );

    return Scaffold(
      body: Row(
        children: [
          TypeRail(
            allNotesType: allNotesType,
            kinds: mockNoteKinds,
            selectedId: _selectedTypeId,
            onSelect: (id) => setState(() => _selectedTypeId = id),
            onSettingsTap: _openSettings,
            onAddTap: _addTapped,
          ),
          Expanded(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Text(
                      selectedType.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontSize: 20),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _SearchField(
                      fieldKey: const Key('home-search-field'),
                      onChanged: (value) => setState(() => _query = value),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: notes.isEmpty
                        ? Center(
                            child: Text(
                              'No notes yet',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(top: 4, bottom: 80),
                            itemCount: notes.length,
                            itemBuilder: (context, index) => NoteTile(
                              note: notes[index],
                              onTap: () => _noteTapped(notes[index]),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createTapped,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({this.fieldKey, required this.onChanged});

  final Key? fieldKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return TextField(
      key: fieldKey,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search notes',
        prefixIcon: const Icon(Icons.search, size: 20),
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
