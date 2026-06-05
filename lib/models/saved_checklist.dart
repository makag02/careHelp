import 'checklist_item.dart';

/// Data model for a checklist saved by the user.
///
/// This is created from a ChecklistTemplate when the user taps the plus button.
/// Unlike ChecklistTemplate, this can track completed items.
class SavedChecklist {
  final String id;
  final String templateId;
  final String titleKey;
  final String descriptionKey;
  final List<ChecklistItem> itemsList;
  final DateTime createdAt;

  const SavedChecklist({
    required this.id,
    required this.templateId,
    required this.titleKey,
    required this.descriptionKey,
    required this.itemsList,
    required this.createdAt,
  });

  /// Creates a new SavedChecklist with updated values.
  ///
  /// Any field not provided keeps its current value.
  /// This is useful because SavedChecklist is immutable and its fields are final.
  ///
  /// Example:
  ///   final updatedChecklist = checklist.copyWith(items: updatedItems);
  SavedChecklist copyWith({
    String? id,
    String? templateId,
    String? titleKey,
    String? descriptionKey,
    List<ChecklistItem>? itemsList,
    DateTime? createdAt,
  }) {
    return SavedChecklist(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      titleKey: titleKey ?? this.titleKey,
      descriptionKey: descriptionKey ?? this.descriptionKey,
      itemsList: itemsList ?? this.itemsList,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
