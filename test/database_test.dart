import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/data/voice_storage.dart';
import 'package:lapis/utils/color_hex.dart';
import 'package:lapis/utils/quill_defaults.dart';

import 'test_helpers/fake_path_provider.dart';

void main() {
  late AppDatabase db;
  late Directory tempDir;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    tempDir = setUpFakePathProvider();
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  test('upsertNote persists a note and watchAllNotes reflects it', () async {
    final now = DateTime.now();
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'n1',
        typeId: const Value('notes'),
        title: const Value('Test title'),
        body: const Value('Test body'),
        updatedAt: now,
      ),
    );

    final notes = await db.watchAllNotes().first;
    expect(notes, hasLength(1));
    expect(notes.single.title, 'Test title');
    expect(notes.single.body, 'Test body');
  });

  test('upsertNote with same id updates instead of duplicating', () async {
    final now = DateTime.now();
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'n1',
        title: const Value('First'),
        updatedAt: now,
      ),
    );
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'n1',
        title: const Value('Updated'),
        updatedAt: now,
      ),
    );

    final notes = await db.watchAllNotes().first;
    expect(notes, hasLength(1));
    expect(notes.single.title, 'Updated');
  });

  test('deleteNote removes it from watchAllNotes', () async {
    final now = DateTime.now();
    await db.upsertNote(
      NoteEntriesCompanion.insert(id: 'n1', updatedAt: now),
    );
    await db.deleteNote('n1');

    final notes = await db.watchAllNotes().first;
    expect(notes, isEmpty);
  });

  test('upsertList persists a list with its items JSON', () async {
    final now = DateTime.now();
    await db.upsertList(
      ListEntriesCompanion.insert(
        id: 'l1',
        title: const Value('Groceries'),
        itemsJson: const Value('[{"id":"i1","text":"Eggs","checked":false}]'),
        updatedAt: now,
      ),
    );

    final lists = await db.watchAllLists().first;
    expect(lists, hasLength(1));
    expect(lists.single.title, 'Groceries');
    expect(lists.single.itemsJson, contains('Eggs'));
  });

  test('upsertList with same id updates instead of duplicating', () async {
    final now = DateTime.now();
    await db.upsertList(
      ListEntriesCompanion.insert(id: 'l1', title: const Value('First'), updatedAt: now),
    );
    await db.upsertList(
      ListEntriesCompanion.insert(id: 'l1', title: const Value('Updated'), updatedAt: now),
    );

    final lists = await db.watchAllLists().first;
    expect(lists, hasLength(1));
    expect(lists.single.title, 'Updated');
  });

  test('deleteList removes it from watchAllLists', () async {
    final now = DateTime.now();
    await db.upsertList(
      ListEntriesCompanion.insert(id: 'l1', updatedAt: now),
    );
    await db.deleteList('l1');

    final lists = await db.watchAllLists().first;
    expect(lists, isEmpty);
  });

  test('upsertPage persists a page under its notebook', () async {
    final now = DateTime.now();
    await db.upsertNotebook(
      NotebookEntriesCompanion.insert(id: 'nb1', title: const Value('Journal'), updatedAt: now),
    );
    await db.upsertPage(
      NotebookPagesCompanion.insert(
        id: 'p1',
        notebookId: 'nb1',
        title: const Value('Page one'),
        body: const Value('First page body'),
        position: const Value(0),
        updatedAt: now,
      ),
    );

    final pages = await db.watchAllNotebookPages().first;
    expect(pages, hasLength(1));
    expect(pages.single.notebookId, 'nb1');
    expect(pages.single.title, 'Page one');
  });

  test('deleteNotebook cascades to delete its pages', () async {
    final now = DateTime.now();
    await db.upsertNotebook(
      NotebookEntriesCompanion.insert(id: 'nb1', title: const Value('Journal'), updatedAt: now),
    );
    await db.upsertPage(
      NotebookPagesCompanion.insert(id: 'p1', notebookId: 'nb1', position: const Value(0), updatedAt: now),
    );
    await db.upsertPage(
      NotebookPagesCompanion.insert(id: 'p2', notebookId: 'nb1', position: const Value(1), updatedAt: now),
    );

    await db.deleteNotebook('nb1');

    final notebooks = await db.watchAllNotebooks().first;
    final pages = await db.watchAllNotebookPages().first;
    expect(notebooks, isEmpty);
    expect(pages, isEmpty);
  });

  test('deletePage removes only that page, leaving the notebook and other pages', () async {
    final now = DateTime.now();
    await db.upsertNotebook(
      NotebookEntriesCompanion.insert(id: 'nb1', title: const Value('Journal'), updatedAt: now),
    );
    await db.upsertPage(
      NotebookPagesCompanion.insert(id: 'p1', notebookId: 'nb1', position: const Value(0), updatedAt: now),
    );
    await db.upsertPage(
      NotebookPagesCompanion.insert(id: 'p2', notebookId: 'nb1', position: const Value(1), updatedAt: now),
    );

    await db.deletePage('p1');

    final notebooks = await db.watchAllNotebooks().first;
    final pages = await db.watchAllNotebookPages().first;
    expect(notebooks, hasLength(1));
    expect(pages.map((p) => p.id), ['p2']);
  });

  test('upsertCode persists a code entry with its language', () async {
    final now = DateTime.now();
    await db.upsertCode(
      CodeEntriesCompanion.insert(
        id: 'c1',
        title: const Value('Merge helper'),
        language: const Value('dart'),
        body: const Value('int merge() => 1;'),
        updatedAt: now,
      ),
    );

    final code = await db.watchAllCode().first;
    expect(code, hasLength(1));
    expect(code.single.title, 'Merge helper');
    expect(code.single.language, 'dart');
  });

  test('upsertCode with same id updates instead of duplicating', () async {
    final now = DateTime.now();
    await db.upsertCode(
      CodeEntriesCompanion.insert(id: 'c1', title: const Value('First'), updatedAt: now),
    );
    await db.upsertCode(
      CodeEntriesCompanion.insert(id: 'c1', title: const Value('Updated'), updatedAt: now),
    );

    final code = await db.watchAllCode().first;
    expect(code, hasLength(1));
    expect(code.single.title, 'Updated');
  });

  test('deleteCode removes it from watchAllCode', () async {
    final now = DateTime.now();
    await db.upsertCode(
      CodeEntriesCompanion.insert(id: 'c1', updatedAt: now),
    );
    await db.deleteCode('c1');

    final code = await db.watchAllCode().first;
    expect(code, isEmpty);
  });

  test('upsertSketch persists a sketch with its lines JSON', () async {
    final now = DateTime.now();
    await db.upsertSketch(
      SketchEntriesCompanion.insert(
        id: 's1',
        title: const Value('Doodle'),
        sketchJson: const Value('{"lines":[{"points":[],"color":4278190080,"width":5.0}]}'),
        updatedAt: now,
      ),
    );

    final sketches = await db.watchAllSketches().first;
    expect(sketches, hasLength(1));
    expect(sketches.single.title, 'Doodle');
    expect(sketches.single.sketchJson, contains('lines'));
  });

  test('upsertSketch with same id updates instead of duplicating', () async {
    final now = DateTime.now();
    await db.upsertSketch(
      SketchEntriesCompanion.insert(id: 's1', title: const Value('First'), updatedAt: now),
    );
    await db.upsertSketch(
      SketchEntriesCompanion.insert(id: 's1', title: const Value('Updated'), updatedAt: now),
    );

    final sketches = await db.watchAllSketches().first;
    expect(sketches, hasLength(1));
    expect(sketches.single.title, 'Updated');
  });

  test('deleteSketch removes it from watchAllSketches', () async {
    final now = DateTime.now();
    await db.upsertSketch(
      SketchEntriesCompanion.insert(id: 's1', updatedAt: now),
    );
    await db.deleteSketch('s1');

    final sketches = await db.watchAllSketches().first;
    expect(sketches, isEmpty);
  });

  test('upsertVoice persists a voice entry with its duration', () async {
    final now = DateTime.now();
    await db.upsertVoice(
      VoiceEntriesCompanion.insert(
        id: 'v1',
        title: const Value('Idea while walking'),
        durationMs: const Value(4200),
        updatedAt: now,
      ),
    );

    final voice = await db.watchAllVoice().first;
    expect(voice, hasLength(1));
    expect(voice.single.title, 'Idea while walking');
    expect(voice.single.durationMs, 4200);
  });

  test('upsertVoice with same id updates instead of duplicating', () async {
    final now = DateTime.now();
    await db.upsertVoice(
      VoiceEntriesCompanion.insert(id: 'v1', title: const Value('First'), updatedAt: now),
    );
    await db.upsertVoice(
      VoiceEntriesCompanion.insert(id: 'v1', title: const Value('Updated'), updatedAt: now),
    );

    final voice = await db.watchAllVoice().first;
    expect(voice, hasLength(1));
    expect(voice.single.title, 'Updated');
  });

  test('deleteVoice removes the row and its audio file', () async {
    final now = DateTime.now();
    await db.upsertVoice(
      VoiceEntriesCompanion.insert(id: 'v1', updatedAt: now),
    );
    final audioFile = File(await voiceFilePath('v1'));
    await audioFile.create(recursive: true);
    expect(await audioFile.exists(), isTrue);

    await db.deleteVoice('v1');

    final voice = await db.watchAllVoice().first;
    expect(voice, isEmpty);
    expect(await audioFile.exists(), isFalse);
  });

  test('upsertNote persists a rich-text bodyDelta alongside the plain body', () async {
    final now = DateTime.now();
    const delta = '[{"insert":"Hello "},{"insert":"world","attributes":{"size":"28"}},{"insert":"\\n"}]';
    await db.upsertNote(
      NoteEntriesCompanion.insert(
        id: 'n1',
        title: const Value('Big text'),
        body: const Value('Hello world'),
        bodyDelta: const Value(delta),
        updatedAt: now,
      ),
    );

    final notes = await db.watchAllNotes().first;
    expect(notes.single.body, 'Hello world');
    expect(notes.single.bodyDelta, delta);
  });

  test('upsertNote defaults to an empty bodyDelta when not specified', () async {
    final now = DateTime.now();
    await db.upsertNote(
      NoteEntriesCompanion.insert(id: 'n1', updatedAt: now),
    );

    final notes = await db.watchAllNotes().first;
    expect(notes.single.bodyDelta, emptyQuillDeltaJson);
  });

  test('a freshly created database is seeded with the default quick font colors',
      () async {
    final colors = await db.getQuickFontColors();
    expect(colors.map((c) => c.slot), [0, 1, 2, 3, 4]);
    expect(colors.map((c) => c.colorHex).toList(), defaultQuickFontColorHexes);
  });

  test('setQuickFontColor replaces only the targeted slot', () async {
    await db.setQuickFontColor(2, '#ff00ff');

    final colors = await db.getQuickFontColors();
    expect(colors[2].colorHex, '#ff00ff');
    expect(colors[0].colorHex, defaultQuickFontColorHexes[0]);
    expect(colors[1].colorHex, defaultQuickFontColorHexes[1]);
    expect(colors[3].colorHex, defaultQuickFontColorHexes[3]);
    expect(colors[4].colorHex, defaultQuickFontColorHexes[4]);
  });
}
