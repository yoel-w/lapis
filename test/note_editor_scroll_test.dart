import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/screens/note_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  testWidgets(
      'a note body longer than the visible screen does not overflow, and scrolls to reveal the rest',
      (tester) async {
    final now = DateTime.now();
    final longBody = List.generate(200, (i) => 'line $i').join('\n');
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'n1',
        title: const Value('Long note'),
        body: Value(longBody),
        updatedAt: now,
      ),
    );
    final entry = (await db.select(db.noteEntries).get()).single;

    await tester.pumpWidget(MaterialApp(
      home: NoteEditorScreen(database: db, existing: entry),
    ));
    await tester.pump();

    // A layout overflow would surface as a FlutterError from RenderFlex
    // during the pump above; fail loudly if one slipped through instead.
    expect(tester.takeException(), isNull);

    final editor = tester.widget<QuillEditor>(find.byType(QuillEditor));
    final position = editor.scrollController.position;
    expect(
      position.maxScrollExtent,
      greaterThan(0),
      reason: 'body should be scrollable once its content overflows the visible area',
    );

    // Actually scroll and confirm it moves.
    await tester.drag(find.byType(QuillEditor), const Offset(0, -2000));
    await tester.pump();
    expect(position.pixels, greaterThan(0));
  });
}
