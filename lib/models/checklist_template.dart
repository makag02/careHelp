/// Data model for a full checklist.
///
/// Default checklists from the data folder.
/// Should not be modifeied directly when user saves or checks a checklist item.

import 'checklist_item.dart';

class ChecklistTemplate {
  final String id;
  final String titleKey;
  final String descriptionKey;
  final List<ChecklistItem> itemsList;

  const ChecklistTemplate({
    required this.id,
    required this.titleKey,
    required this.descriptionKey,
    required this.itemsList,
  });
}
