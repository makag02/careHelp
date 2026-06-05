import 'package:drift/drift.dart';
import 'package:flutter/material.dart';

import '../database/app_database.dart';
import '../models/checklist_item.dart';
import '../models/checklist_template.dart';
import '../models/saved_checklist.dart';

/// Manages the user's saved checklists.
class ChecklistProvider extends ChangeNotifier {
  final AppDatabase database;

  ChecklistProvider({required this.database});

  final List<SavedChecklist> _savedChecklists = [];

  bool _isLoading = false;

  /// Getter for read-only view of checklists.
  List<SavedChecklist> get savedChecklists {
    return List.unmodifiable(_savedChecklists);
  }

  /// Getter for loading state.
  bool get isLoading {
    return _isLoading;
  }

  /// Loads saved checklists from Drift database.
  Future<void> loadSavedChecklists() async {
    _isLoading = true;
    notifyListeners();

    final checklistRows = await database.getAllSavedChecklists();

    _savedChecklists.clear();

    for (final checklistRow in checklistRows) {
      final itemRows = await database.getItemsForChecklist(checklistRow.id);

      final items = itemRows.map((itemRow) {
        return ChecklistItem(
          id: itemRow.id,
          textKey: itemRow.textKey,
          isCheck: itemRow.isCheck,
        );
      }).toList();

      _savedChecklists.add(
        SavedChecklist(
          id: checklistRow.id,
          templateId: checklistRow.templateId,
          titleKey: checklistRow.titleKey,
          descriptionKey: checklistRow.descriptionKey,
          itemsList: items,
          createdAt: checklistRow.createdAt,
        ),
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Creates new SavedChecklist from a ChecklistTemplate.
  Future<SavedChecklist> saveFromTemplate(ChecklistTemplate template) async {
    final now = DateTime.now();

    final savedChecklist = SavedChecklist(
      id: _makeId(now),
      templateId: template.id,
      titleKey: template.titleKey,
      descriptionKey: template.descriptionKey,
      itemsList: template.itemsList.map((item) {
        return item.copyWith(isCheck: false);
      }).toList(),
      createdAt: now,
    );

    await database.insertSavedChecklist(
      SavedChecklistTableCompanion(
        id: Value(savedChecklist.id),
        templateId: Value(savedChecklist.templateId),
        titleKey: Value(savedChecklist.titleKey),
        descriptionKey: Value(savedChecklist.descriptionKey),
        createdAt: Value(savedChecklist.createdAt),
      ),
      savedChecklist.itemsList.map((item) {
        return ChecklistItemTableCompanion(
          id: Value(item.id),
          checklistId: Value(savedChecklist.id),
          textKey: Value(item.textKey),
          isCheck: Value(item.isCheck),
        );
      }).toList(),
    );

    _savedChecklists.add(savedChecklist);
    notifyListeners();

    return savedChecklist;
  }

  /// Finds one saved checklist by id.
  SavedChecklist? getChecklistById(String checklistId) {
    for (final checklist in _savedChecklists) {
      if (checklist.id == checklistId) {
        return checklist;
      }
    }

    return null;
  }

  /// Toggles one checklist item between checked and unchecked.
  Future<void> toggleItem(String checklistId, String itemId) async {
    final checklistIndex = _savedChecklists.indexWhere(
      (checklist) => checklist.id == checklistId,
    );

    if (checklistIndex == -1) {
      return;
    }

    final checklist = _savedChecklists[checklistIndex];

    final updatedItems = checklist.itemsList.map((item) {
      if (item.id == itemId) {
        return item.copyWith(isCheck: !item.isCheck);
      }

      return item;
    }).toList();

    final updatedItem = updatedItems.firstWhere((item) => item.id == itemId);

    await database.updateChecklistItem(
      checklistId: checklistId,
      itemId: itemId,
      isCheck: updatedItem.isCheck,
    );

    _savedChecklists[checklistIndex] = checklist.copyWith(
      itemsList: updatedItems,
    );

    notifyListeners();
  }

  /// Deletes a saved checklist.
  Future<void> deleteChecklist(String checklistId) async {
    await database.deleteSavedChecklist(checklistId);

    _savedChecklists.removeWhere((checklist) => checklist.id == checklistId);

    notifyListeners();
  }

  /// Helper to make a unique id using the current timestamp.
  String _makeId(DateTime now) {
    return now.microsecondsSinceEpoch.toString();
  }
}
