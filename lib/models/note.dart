class Note {
  const Note({
    required this.id,
    required this.typeId,
    required this.title,
    required this.preview,
    required this.searchText,
    required this.updatedAt,
  });

  final String id;
  final String typeId;
  final String title;

  /// Short summary shown on the tile (e.g. a body snippet, or "3/5 checked").
  final String preview;

  /// Full text this note matches against when searching — may include
  /// content (like list item text) that isn't part of [preview].
  final String searchText;

  final DateTime updatedAt;
}

/// Notes matching [typeId] (pass `allTypeId` to match every type) and
/// [query] (matched against [Note.searchText], case-insensitively), newest
/// first.
List<Note> filterAndSortNotes({
  required List<Note> notes,
  required String typeId,
  required String allTypeId,
  required String query,
}) {
  final lowerQuery = query.toLowerCase();
  return notes.where((note) {
    final matchesType = typeId == allTypeId || note.typeId == typeId;
    final matchesQuery =
        query.isEmpty || note.searchText.toLowerCase().contains(lowerQuery);
    return matchesType && matchesQuery;
  }).toList()
    ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
}
