import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class SavedChecklistTable extends Table {
  TextColumn get id => text()();
  TextColumn get templateId => text()();
  TextColumn get titleKey => text()();
  TextColumn get descriptionKey => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class ChecklistItemTable extends Table {
  TextColumn get id => text()();
  TextColumn get checklistId => text()();
  TextColumn get textKey => text()();
  BoolColumn get isCheck => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id, checklistId};
}

@DriftDatabase(
  tables: [
    SavedChecklistTable,
    ChecklistItemTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<SavedChecklistTableData>> getAllSavedChecklists() {
    return select(savedChecklistTable).get();
  }

  Future<List<ChecklistItemTableData>> getItemsForChecklist(
    String checklistId,
  ) {
    return (select(checklistItemTable)
          ..where((item) => item.checklistId.equals(checklistId)))
        .get();
  }

  Future<void> insertSavedChecklist(
    SavedChecklistTableCompanion checklist,
    List<ChecklistItemTableCompanion> items,
  ) async {
    await batch((batch) {
      batch.insert(savedChecklistTable, checklist);
      batch.insertAll(checklistItemTable, items);
    });
  }

  Future<void> updateChecklistItem({
    required String checklistId,
    required String itemId,
    required bool isCheck,
  }) {
    return (update(checklistItemTable)
          ..where(
            (item) =>
                item.checklistId.equals(checklistId) & item.id.equals(itemId),
          ))
        .write(
      ChecklistItemTableCompanion(
        isCheck: Value(isCheck),
      ),
    );
  }

  Future<void> deleteSavedChecklist(String checklistId) async {
    await (delete(checklistItemTable)
          ..where((item) => item.checklistId.equals(checklistId)))
        .go();

    await (delete(savedChecklistTable)
          ..where((checklist) => checklist.id.equals(checklistId)))
        .go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'carehelp.sqlite'));
    return NativeDatabase(file);
  });
}