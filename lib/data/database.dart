import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/list_item.dart';
import '../models/note.dart';
import '../utils/color_hex.dart';
import '../utils/quill_defaults.dart';
import 'voice_storage.dart';

part 'database.g.dart';

extension NoteEntryMapping on NoteEntry {
  Note toNote() => Note(
        id: id,
        typeId: typeId,
        title: title,
        preview: body,
        searchText: '$title $body',
        updatedAt: updatedAt,
      );
}

extension ListEntryMapping on ListEntry {
  Note toNote() {
    final items = decodeListItems(itemsJson);
    final checkedCount = items.where((item) => item.checked).length;
    final preview =
        items.isEmpty ? 'No items yet' : '$checkedCount/${items.length} checked';
    final itemText = items.map((item) => item.text).join(' ');
    return Note(
      id: id,
      typeId: 'lists',
      title: title,
      preview: preview,
      searchText: '$title $itemText',
      updatedAt: updatedAt,
    );
  }
}

extension NotebookEntryMapping on NotebookEntry {
  Note toNote(List<NotebookPage> pages) {
    final pageCount = pages.length;
    final preview =
        pageCount == 0 ? 'No pages yet' : '$pageCount page${pageCount == 1 ? '' : 's'}';
    final pagesText = pages.map((page) => '${page.title} ${page.body}').join(' ');
    return Note(
      id: id,
      typeId: 'notebook',
      title: title,
      preview: preview,
      searchText: '$title $pagesText',
      updatedAt: updatedAt,
    );
  }
}

extension CodeEntryMapping on CodeEntry {
  Note toNote() => Note(
        id: id,
        typeId: 'code',
        title: title,
        preview: body,
        searchText: '$title $language $body',
        updatedAt: updatedAt,
      );
}

extension SketchEntryMapping on SketchEntry {
  Note toNote() {
    final lineCount = (jsonDecode(sketchJson)['lines'] as List).length;
    final preview =
        lineCount == 0 ? 'Empty sketch' : '$lineCount stroke${lineCount == 1 ? '' : 's'}';
    return Note(
      id: id,
      typeId: 'sketch',
      title: title,
      preview: preview,
      searchText: title,
      updatedAt: updatedAt,
    );
  }
}

extension VoiceEntryMapping on VoiceEntry {
  Note toNote() {
    final seconds = (durationMs / 1000).round();
    final preview = durationMs == 0 ? 'Not recorded' : '${seconds}s recording';
    return Note(
      id: id,
      typeId: 'voice',
      title: title,
      preview: preview,
      searchText: title,
      updatedAt: updatedAt,
    );
  }
}

class NoteEntries extends Table {
  TextColumn get id => text()();
  TextColumn get typeId => text().withDefault(const Constant('notes'))();
  TextColumn get title => text().withDefault(const Constant(''))();

  /// Plain-text mirror of [bodyDelta], kept in sync on every save. Used for
  /// tile previews and search — nothing reads formatting from this.
  TextColumn get body => text().withDefault(const Constant(''))();

  /// The note body as a Quill Delta (JSON-encoded), preserving per-range
  /// formatting such as font size.
  TextColumn get bodyDelta =>
      text().withDefault(const Constant(emptyQuillDeltaJson))();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class ListEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get itemsJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class NotebookEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class NotebookPages extends Table {
  TextColumn get id => text()();
  TextColumn get notebookId => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get body => text().withDefault(const Constant(''))();
  IntColumn get position => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class CodeEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get language => text().withDefault(const Constant('plaintext'))();
  TextColumn get body => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SketchEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get sketchJson =>
      text().withDefault(const Constant('{"lines":[]}'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class VoiceEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// A user-customizable palette of quick-access colors shown in the font
/// color tool. Fixed-size (one row per [slot]) rather than a single JSON
/// blob so a single swatch can be replaced without touching the rest.
class QuickFontColors extends Table {
  IntColumn get slot => integer()();
  TextColumn get colorHex => text()();

  @override
  Set<Column> get primaryKey => {slot};
}

@DriftDatabase(tables: [
  NoteEntries,
  ListEntries,
  NotebookEntries,
  NotebookPages,
  CodeEntries,
  SketchEntries,
  VoiceEntries,
  QuickFontColors,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @visibleForTesting
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultQuickFontColors();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(listEntries);
          }
          if (from < 3) {
            await m.createTable(notebookEntries);
            await m.createTable(notebookPages);
          }
          if (from < 4) {
            await m.createTable(codeEntries);
          }
          if (from < 5) {
            await m.createTable(sketchEntries);
          }
          if (from < 6) {
            await m.createTable(voiceEntries);
          }
          // (schema 7 added a per-note fontSize column that was replaced by
          // per-range formatting in bodyDelta before shipping; nothing to do.)
          if (from < 8) {
            await m.addColumn(noteEntries, noteEntries.bodyDelta);
          }
          if (from < 9) {
            await m.createTable(quickFontColors);
            await _seedDefaultQuickFontColors();
          }
        },
      );

  Future<void> _seedDefaultQuickFontColors() async {
    for (var i = 0; i < defaultQuickFontColorHexes.length; i++) {
      await into(quickFontColors).insertOnConflictUpdate(
        QuickFontColorsCompanion.insert(slot: Value(i), colorHex: defaultQuickFontColorHexes[i]),
      );
    }
  }

  Stream<List<NoteEntry>> watchAllNotes() {
    return (select(noteEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertNote(NoteEntriesCompanion note) {
    return into(noteEntries).insertOnConflictUpdate(note);
  }

  Future<void> deleteNote(String id) {
    return (delete(noteEntries)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<ListEntry>> watchAllLists() {
    return (select(listEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertList(ListEntriesCompanion list) {
    return into(listEntries).insertOnConflictUpdate(list);
  }

  Future<void> deleteList(String id) {
    return (delete(listEntries)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<NotebookEntry>> watchAllNotebooks() {
    return (select(notebookEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<NotebookPage>> watchAllNotebookPages() {
    return (select(notebookPages)
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .watch();
  }

  Future<void> upsertNotebook(NotebookEntriesCompanion notebook) {
    return into(notebookEntries).insertOnConflictUpdate(notebook);
  }

  Future<void> deleteNotebook(String id) async {
    await (delete(notebookPages)..where((t) => t.notebookId.equals(id))).go();
    await (delete(notebookEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<void> upsertPage(NotebookPagesCompanion page) {
    return into(notebookPages).insertOnConflictUpdate(page);
  }

  Future<void> deletePage(String id) {
    return (delete(notebookPages)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<CodeEntry>> watchAllCode() {
    return (select(codeEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertCode(CodeEntriesCompanion code) {
    return into(codeEntries).insertOnConflictUpdate(code);
  }

  Future<void> deleteCode(String id) {
    return (delete(codeEntries)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<SketchEntry>> watchAllSketches() {
    return (select(sketchEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertSketch(SketchEntriesCompanion sketch) {
    return into(sketchEntries).insertOnConflictUpdate(sketch);
  }

  Future<void> deleteSketch(String id) {
    return (delete(sketchEntries)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<VoiceEntry>> watchAllVoice() {
    return (select(voiceEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertVoice(VoiceEntriesCompanion voice) {
    return into(voiceEntries).insertOnConflictUpdate(voice);
  }

  Future<void> deleteVoice(String id) async {
    await (delete(voiceEntries)..where((t) => t.id.equals(id))).go();
    await deleteVoiceFile(id);
  }

  // One-shot rather than watched: the palette only needs to be current
  // when the picker opens, and a plain Future avoids ever holding a live
  // stream subscription open on a widget that gets torn down.
  Future<List<QuickFontColor>> getQuickFontColors() {
    return (select(quickFontColors)..orderBy([(t) => OrderingTerm.asc(t.slot)]))
        .get();
  }

  Future<void> setQuickFontColor(int slot, String colorHex) {
    return into(quickFontColors).insertOnConflictUpdate(
      QuickFontColorsCompanion.insert(slot: Value(slot), colorHex: colorHex),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'lapis.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
