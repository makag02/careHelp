// ignore: dangling_library_doc_comments
/// Data model for one checklist item.
///
/// textKey is a localization key and isCheck tracks whether user checked this off

class ChecklistItem {
  final String id;
  final String textKey;
  final bool isCheck;

  ChecklistItem({
    required this.id,
    required this.textKey,
    this.isCheck = false,
  });

  /// Creates a new ChecklistItem with updated values.
  ///
  /// Any field not provided keeps its current value.
  /// This is useful for provider because ChecklistItem is immutable.
  ChecklistItem copyWith({String? id, String? textKey, bool? isCheck}) {
    return ChecklistItem(
      id: id ?? this.id,
      textKey: textKey ?? this.textKey,
      isCheck: isCheck ?? this.isCheck,
    );
  }
}
