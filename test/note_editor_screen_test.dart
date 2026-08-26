import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/screens/note_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  testWidgets('typing persists a new note', (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));

    await tester.enterText(find.byType(TextField).first, 'My title');
    await tester.pump(const Duration(milliseconds: 500));

    final notes = await db.select(db.noteEntries).get();
    expect(notes, hasLength(1));
    expect(notes.single.title, 'My title');
  });

  testWidgets('a newly created note cleared back to empty is deleted, not orphaned',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));

    await tester.enterText(find.byType(TextField).first, 'Temp');
    await tester.pump(const Duration(milliseconds: 500));

    var notes = await db.select(db.noteEntries).get();
    expect(notes, hasLength(1));

    await tester.enterText(find.byType(TextField).first, '');
    await tester.pump(const Duration(milliseconds: 500));

    notes = await db.select(db.noteEntries).get();
    expect(notes, isEmpty);
  });
}
