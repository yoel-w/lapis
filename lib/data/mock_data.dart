import 'package:flutter/material.dart';

import '../models/note.dart';
import '../models/note_type.dart';

/// Pseudo-type shown above the divider: aggregates every kind below it.
const allNotesType = NoteType(
  id: 'all',
  name: 'All Notes',
  icon: Icons.grid_view_rounded,
);

/// Fixed, built-in note kinds shown below the divider in the rail.
final mockNoteKinds = <NoteType>[
  const NoteType(id: 'notes', name: 'Notes', icon: Icons.description_outlined),
  const NoteType(id: 'lists', name: 'Lists', icon: Icons.checklist_rounded),
  const NoteType(id: 'notebook', name: 'Notebook', icon: Icons.menu_book_rounded),
  const NoteType(id: 'code', name: 'Code', icon: Icons.code_rounded),
  const NoteType(id: 'sketch', name: 'Sketch', icon: Icons.brush_rounded),
  const NoteType(id: 'voice', name: 'Voice', icon: Icons.mic_rounded),
];

final mockNotes = <Note>[
  Note(
    id: '5',
    typeId: 'code',
    title: 'CRDT merge snippet',
    preview: 'Hlc merge(Hlc a, Hlc b) { return a.compareTo(b) > 0 ? a : b; }',
    searchText: 'CRDT merge snippet Hlc merge(Hlc a, Hlc b) { return a.compareTo(b) > 0 ? a : b; }',
    updatedAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Note(
    id: '7',
    typeId: 'sketch',
    title: 'Rail layout sketch',
    preview: 'Quick doodle of the settings + type rail spacing...',
    searchText: 'Rail layout sketch Quick doodle of the settings + type rail spacing...',
    updatedAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  Note(
    id: '8',
    typeId: 'voice',
    title: 'Idea while walking',
    preview: '0:42 voice memo',
    searchText: 'Idea while walking',
    updatedAt: DateTime.now().subtract(const Duration(days: 6)),
  ),
];
