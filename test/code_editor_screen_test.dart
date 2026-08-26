import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/screens/code_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  // CodeField renders two internal TextFields (a line-number gutter plus
  // the actual code field), so find.byKey on the wrapper matches two
  // EditableText descendants. Target the real one explicitly.
  Finder codeBodyField() => find
      .descendant(
        of: find.byKey(const Key('code-body-field')),
        matching: find.byType(TextField),
      )
      .last;

  testWidgets('typing title and code persists both, defaulting to plaintext',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: CodeEditorScreen(database: db)));

    await tester.enterText(find.byKey(const Key('code-title-field')), 'Merge helper');
    await tester.enterText(codeBodyField(), 'int merge() => 1;');
    await tester.pump(const Duration(milliseconds: 500));

    final entries = await db.select(db.codeEntries).get();
    expect(entries, hasLength(1));
    expect(entries.single.title, 'Merge helper');
    expect(entries.single.body, 'int merge() => 1;');
    expect(entries.single.language, 'plaintext');
  });

  testWidgets('picking a language from the menu persists it', (tester) async {
    await tester.pumpWidget(MaterialApp(home: CodeEditorScreen(database: db)));

    await tester.enterText(find.byKey(const Key('code-title-field')), 'Merge helper');
    await tester.tap(find.byKey(const Key('code-language-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dart').last);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));

    final entries = await db.select(db.codeEntries).get();
    expect(entries.single.language, 'dart');
  });

  testWidgets('a newly created snippet cleared back to empty is deleted, not orphaned',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: CodeEditorScreen(database: db)));

    await tester.enterText(find.byKey(const Key('code-title-field')), 'Temp');
    await tester.pump(const Duration(milliseconds: 500));

    var entries = await db.select(db.codeEntries).get();
    expect(entries, hasLength(1));

    await tester.enterText(find.byKey(const Key('code-title-field')), '');
    await tester.pump(const Duration(milliseconds: 500));

    entries = await db.select(db.codeEntries).get();
    expect(entries, isEmpty);
  });
}
