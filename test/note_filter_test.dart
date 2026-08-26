import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/models/note.dart';

Note _note({
  required String id,
  required String typeId,
  required String title,
  String preview = '',
  String? searchText,
  DateTime? updatedAt,
}) {
  return Note(
    id: id,
    typeId: typeId,
    title: title,
    preview: preview,
    searchText: searchText ?? '$title $preview',
    updatedAt: updatedAt ?? DateTime(2026, 1, 1),
  );
}

void main() {
  test('a keyword that only appears inside a list item\'s searchText matches', () {
    final groceries = _note(
      id: 'l1',
      typeId: 'lists',
      title: 'Groceries',
      searchText: 'Groceries Pumpernickel bread',
    );
    final unrelated = _note(
      id: 'n1',
      typeId: 'notes',
      title: 'Unrelated note',
      searchText: 'Unrelated note Nothing to do with bread',
    );

    final results = filterAndSortNotes(
      notes: [groceries, unrelated],
      typeId: 'all',
      allTypeId: 'all',
      query: 'pumpernickel',
    );

    expect(results, hasLength(1));
    expect(results.single.id, 'l1');
  });

  test('search is case-insensitive and matches mid-word', () {
    final note = _note(id: 'n1', typeId: 'notes', title: 'Roadmap', searchText: 'Roadmap Q3 milestones');

    final results = filterAndSortNotes(
      notes: [note],
      typeId: 'all',
      allTypeId: 'all',
      query: 'MILESTONE',
    );

    expect(results, hasLength(1));
  });

  test('type filter and search combine with AND', () {
    final matchingTypeAndQuery = _note(id: '1', typeId: 'lists', title: 'Groceries', searchText: 'Groceries bread');
    final matchingQueryWrongType = _note(id: '2', typeId: 'notes', title: 'Bread recipe', searchText: 'Bread recipe');

    final results = filterAndSortNotes(
      notes: [matchingTypeAndQuery, matchingQueryWrongType],
      typeId: 'lists',
      allTypeId: 'all',
      query: 'bread',
    );

    expect(results.map((n) => n.id), ['1']);
  });

  test('results are sorted newest first', () {
    final older = _note(
      id: 'old',
      typeId: 'notes',
      title: 'Older',
      updatedAt: DateTime(2026, 1, 1),
    );
    final newer = _note(
      id: 'new',
      typeId: 'notes',
      title: 'Newer',
      updatedAt: DateTime(2026, 6, 1),
    );

    final results = filterAndSortNotes(
      notes: [older, newer],
      typeId: 'all',
      allTypeId: 'all',
      query: '',
    );

    expect(results.map((n) => n.id), ['new', 'old']);
  });
}
