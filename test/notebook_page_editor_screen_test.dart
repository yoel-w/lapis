import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/screens/notebook_page_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  testWidgets('typing persists a new page under its notebook', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: NotebookPageEditorScreen(database: db, notebookId: 'nb1', position: 2),
    ));

    await tester.enterText(find.byKey(const Key('page-title-field')), 'Chapter one');
    await tester.pump(const Duration(milliseconds: 500));

    final pages = await db.select(db.notebookPages).get();
    expect(pages, hasLength(1));
    expect(pages.single.notebookId, 'nb1');
    expect(pages.single.title, 'Chapter one');
    expect(pages.single.position, 2);
  });

  testWidgets('a newly created page cleared back to empty is deleted, not orphaned',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: NotebookPageEditorScreen(database: db, notebookId: 'nb1'),
    ));

    await tester.enterText(find.byKey(const Key('page-title-field')), 'Temp');
    await tester.pump(const Duration(milliseconds: 500));

    var pages = await db.select(db.notebookPages).get();
    expect(pages, hasLength(1));

    await tester.enterText(find.byKey(const Key('page-title-field')), '');
    await tester.pump(const Duration(milliseconds: 500));

    pages = await db.select(db.notebookPages).get();
    expect(pages, isEmpty);
  });
}
