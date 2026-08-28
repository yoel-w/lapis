import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/screens/sketch_editor_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  testWidgets('drawing a stroke and setting a title persists both', (tester) async {
    await tester.pumpWidget(MaterialApp(home: SketchEditorScreen(database: db)));

    await tester.enterText(find.byKey(const Key('sketch-title-field')), 'Doodle');

    await tester.drag(find.byKey(const Key('sketch-canvas')), const Offset(80, 80));
    await tester.pump(const Duration(milliseconds: 500));

    final sketches = await db.select(db.sketchEntries).get();
    expect(sketches, hasLength(1));
    expect(sketches.single.title, 'Doodle');
    final lines = jsonDecode(sketches.single.sketchJson)['lines'] as List;
    expect(lines, isNotEmpty);
  });

  testWidgets('a newly created sketch left empty is not persisted', (tester) async {
    await tester.pumpWidget(MaterialApp(home: SketchEditorScreen(database: db)));
    await tester.pump(const Duration(milliseconds: 500));

    final sketches = await db.select(db.sketchEntries).get();
    expect(sketches, isEmpty);
  });

  testWidgets('a newly created sketch cleared back to empty is deleted, not orphaned',
      (tester) async {
    await tester.pumpWidget(MaterialApp(home: SketchEditorScreen(database: db)));

    await tester.enterText(find.byKey(const Key('sketch-title-field')), 'Temp');
    await tester.pump(const Duration(milliseconds: 500));

    var sketches = await db.select(db.sketchEntries).get();
    expect(sketches, hasLength(1));

    await tester.enterText(find.byKey(const Key('sketch-title-field')), '');
    await tester.pump(const Duration(milliseconds: 500));

    sketches = await db.select(db.sketchEntries).get();
    expect(sketches, isEmpty);
  });
}
