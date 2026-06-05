/// Data model for one advice card in the advice view
/// Example: title, summary, icon, and the checklist it opens.
///
/// Title and summary are localization keys.
/// Checklist templates are linked by a checklistTemplateID
///
/// User clicks card on advice screen and it switches to a summary screen
/// advice_cards.dart builds all the advice cards

class AdviceCardData {
  final String id; // unique id
  final String titleKey; // localization key
  final String summaryKey; // localization key
  final String
  checklistTemplateId; // checklist linked to this card. ids should be the same for linked items

  const AdviceCardData({
    required this.id,
    required this.titleKey,
    required this.summaryKey,
    required this.checklistTemplateId,
  });
}
