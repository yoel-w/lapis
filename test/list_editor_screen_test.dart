import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/models/list_item.dart';
import 'package:lapis/screens/list_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  testWidgets('typing a title, adding an item, and checking it off persists',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: ListEditorScreen(database: db),
    ));

    await tester.enterText(find.byKey(const Key('list-title-field')), 'Groceries');
    await tester.enterText(find.byKey(const Key('list-new-item-field')), 'Eggs');
    await tester.tap(find.byKey(const Key('list-add-item-button')));
    await tester.pump();

    expect(find.text('Eggs'), findsOneWidget);

    // Let the debounced autosave fire.
    await tester.pump(const Duration(milliseconds: 500));

    var lists = await db.select(db.listEntries).get();
    expect(lists, hasLength(1));
    expect(lists.single.title, 'Groceries');
    var items = decodeListItems(lists.single.itemsJson);
    expect(items, hasLength(1));
    expect(items.single.text, 'Eggs');
    expect(items.single.checked, isFalse);

    await tester.tap(find.byType(Checkbox));
    await tester.pump(const Duration(milliseconds: 500));

    lists = await db.select(db.listEntries).get();
    items = decodeListItems(lists.single.itemsJson);
    expect(items.single.checked, isTrue);
  });

  testWidgets('leaving an empty list deletes it', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: ListEditorScreen(database: db),
    ));

    await tester.enterText(find.byKey(const Key('list-title-field')), 'Temp');
    await tester.pump(const Duration(milliseconds: 500));

    var lists = await db.select(db.listEntries).get();
    expect(lists, hasLength(1));

    await tester.enterText(find.byKey(const Key('list-title-field')), '');
    await tester.pump(const Duration(milliseconds: 500));

    lists = await db.select(db.listEntries).get();
    expect(lists, isEmpty);
  });
}
