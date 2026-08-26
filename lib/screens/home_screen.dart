import 'package:flutter/material.dart';

import '../data/database.dart';
import '../data/mock_data.dart';
import '../models/note.dart';
import '../models/note_type.dart';
import '../widgets/note_tile.dart';
import '../widgets/type_rail.dart';
import 'list_editor_screen.dart';
import 'note_editor_screen.dart';
import 'notebook_screen.dart';

const _notesKindId = 'notes';
const _listsKindId = 'lists';
const _notebookKindId = 'notebook';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.database});

  final AppDatabase database;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedTypeId = allNotesType.id;
  String _query = '';
  late final Stream<List<NoteEntry>> _notesStream;
  late final Stream<List<ListEntry>> _listsStream;
  late final Stream<List<NotebookEntry>> _notebooksStream;
  late final Stream<List<NotebookPage>> _notebookPagesStream;

  @override
  void initState() {
    super.initState();
    _notesStream = widget.database.watchAllNotes();
    _listsStream = widget.database.watchAllLists();
    _notebooksStream = widget.database.watchAllNotebooks();
    _notebookPagesStream = widget.database.watchAllNotebookPages();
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
    final kind = mockNoteKinds.firstWhere((k) => k.id == _selectedTypeId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('New ${kind.name} — coming soon')),
    );
  }

  void _noteTapped(
    Note note,
    List<NoteEntry> realNotes,
    List<ListEntry> realLists,
    List<NotebookEntry> realNotebooks,
  ) {
    if (note.typeId == _notesKindId) {
      final entry = realNotes.firstWhere((e) => e.id == note.id);
      _openNoteEditor(existing: entry);
      return;
    }
    if (note.typeId == _listsKindId) {
      final entry = realLists.firstWhere((e) => e.id == note.id);
      _openListEditor(existing: entry);
      return;
    }
    if (note.typeId == _notebookKindId) {
      final entry = realNotebooks.firstWhere((e) => e.id == note.id);
      _openNotebook(existing: entry);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Editing ${note.title} — coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<NoteEntry>>(
      stream: _notesStream,
      builder: (context, noteSnapshot) {
        final realNotes = noteSnapshot.data ?? const <NoteEntry>[];
        return StreamBuilder<List<ListEntry>>(
          stream: _listsStream,
          builder: (context, listSnapshot) {
            final realLists = listSnapshot.data ?? const <ListEntry>[];
            return StreamBuilder<List<NotebookEntry>>(
              stream: _notebooksStream,
              builder: (context, notebookSnapshot) {
                final realNotebooks =
                    notebookSnapshot.data ?? const <NotebookEntry>[];
                return StreamBuilder<List<NotebookPage>>(
                  stream: _notebookPagesStream,
                  builder: (context, pagesSnapshot) {
                    final allPages =
                        pagesSnapshot.data ?? const <NotebookPage>[];
                    final allNotes = [
                      ...mockNotes,
                      ...realNotes.map((e) => e.toNote()),
                      ...realLists.map((e) => e.toNote()),
                      ...realNotebooks.map((e) => e.toNote(
                            allPages
                                .where((page) => page.notebookId == e.id)
                                .toList(),
                          )),
                    ];

                    final notes = filterAndSortNotes(
                      notes: allNotes,
                      typeId: _selectedTypeId,
                      allTypeId: allNotesType.id,
                      query: _query,
                    );

                    final selectedType =
                        [allNotesType, ...mockNoteKinds].firstWhere(
                      (t) => t.id == _selectedTypeId,
                      orElse: () => allNotesType,
                    );

                    return _buildScaffold(
                      context: context,
                      notes: notes,
                      selectedType: selectedType,
                      realNotes: realNotes,
                      realLists: realLists,
                      realNotebooks: realNotebooks,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildScaffold({
    required BuildContext context,
    required List<Note> notes,
    required NoteType selectedType,
    required List<NoteEntry> realNotes,
    required List<ListEntry> realLists,
    required List<NotebookEntry> realNotebooks,
  }) {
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
                              onTap: () => _noteTapped(
                                notes[index],
                                realNotes,
                                realLists,
                                realNotebooks,
                              ),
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
