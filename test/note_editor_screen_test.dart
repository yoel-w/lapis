import 'dart:convert';

import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/gestures.dart';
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

  QuillController controllerOf(WidgetTester tester) =>
      tester.widget<QuillEditor>(find.byType(QuillEditor)).controller;

  Future<void> dragFontSizeIcon(WidgetTester tester, {required double dy}) async {
    final center = tester.getCenter(find.byKey(const Key('font-size-drag-area')));
    final gesture = await tester.startGesture(center);
    await tester.pump(kLongPressTimeout + kPressTimeout);
    await gesture.moveBy(Offset(0, dy));
    await tester.pump();
    await gesture.up();
  }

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

  testWidgets('typing into the body persists the plain text and a rich-text delta',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));
    final controller = controllerOf(tester);

    controller.replaceText(0, 0, 'Hello world', const TextSelection.collapsed(offset: 11));
    await tester.pump(const Duration(milliseconds: 500));

    final notes = await db.select(db.noteEntries).get();
    expect(notes, hasLength(1));
    expect(notes.single.body, 'Hello world');
    final delta = jsonDecode(notes.single.bodyDelta) as List;
    expect(delta.any((op) => (op['insert'] as String).contains('Hello')), isTrue);
  });

  testWidgets('an old plain-text note is migrated into the rich document on open',
      (tester) async {
    final now = DateTime.now();
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'legacy1',
        title: const Value('Legacy note'),
        body: const Value('Just plain text'),
        updatedAt: now,
        // bodyDelta left at its default empty-doc placeholder, simulating a
        // note saved before rich text existed.
      ),
    );
    final entry = (await db.select(db.noteEntries).get()).single;

    await tester.pumpWidget(
      MaterialApp(home: NoteEditorScreen(database: db, existing: entry)),
    );

    expect(controllerOf(tester).document.toPlainText().trim(), 'Just plain text');
  });

  testWidgets('changing font size with a selection resizes only that range',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));
    final controller = controllerOf(tester);

    controller.replaceText(0, 0, 'Hello world', const TextSelection.collapsed(offset: 11));
    await tester.pump();

    // Select just "Hello".
    controller.updateSelection(
      const TextSelection(baseOffset: 0, extentOffset: 5),
      ChangeSource.local,
    );
    await tester.pump();

    await dragFontSizeIcon(tester, dy: -100);
    await tester.pump(const Duration(milliseconds: 500));

    final ops = controller.document.toDelta().toJson();
    final helloOp = ops.firstWhere((op) => op['insert'] == 'Hello');
    expect(helloOp['attributes']?['size'], isNotNull);
    final restOp = ops.firstWhere((op) => (op['insert'] as String).contains('world'));
    expect(restOp['attributes']?['size'], isNull);

    final notes = await db.select(db.noteEntries).get();
    expect(jsonDecode(notes.single.bodyDelta), ops);
  });

  testWidgets(
      'changing font size with no selection leaves existing text untouched (sets style for future typing)',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));
    final controller = controllerOf(tester);

    controller.replaceText(0, 0, 'Hello', const TextSelection.collapsed(offset: 5));
    await tester.pump();

    await dragFontSizeIcon(tester, dy: -100);
    await tester.pump();

    final ops = controller.document.toDelta().toJson();
    final helloOp = ops.firstWhere((op) => (op['insert'] as String).contains('Hello'));
    expect(helloOp['attributes']?['size'], isNull);
  });

  testWidgets('changing font color with a selection colors only that range',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: NoteEditorScreen(database: db)));
    final controller = controllerOf(tester);

    controller.replaceText(0, 0, 'Hello world', const TextSelection.collapsed(offset: 11));
    await tester.pump();

    // Select just "Hello".
    controller.updateSelection(
      const TextSelection(baseOffset: 0, extentOffset: 5),
      ChangeSource.local,
    );
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('font-color-swatch-#3e63dd')));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));

    final ops = controller.document.toDelta().toJson();
    final helloOp = ops.firstWhere((op) => op['insert'] == 'Hello');
    expect(helloOp['attributes']?['color'], '#3e63dd');
    final restOp = ops.firstWhere((op) => (op['insert'] as String).contains('world'));
    expect(restOp['attributes']?['color'], isNull);

    final notes = await db.select(db.noteEntries).get();
    expect(jsonDecode(notes.single.bodyDelta), ops);
  });
}
