import 'package:carehelp/views/checklist_edit_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/default_checklists_template.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localization_lookup.dart';
import '../models/advice_card_data.dart';
import '../models/checklist_template.dart';
import '../providers/checklist_provider.dart';

/// Shows details for one advice topic.
///
/// User taps an advice card in advice screen and it opens this over the screen giving the user the
/// summary on what they need to do and gives an option to start a checklist
///

class AdviceSummaryScreen extends StatelessWidget {
  final AdviceCardData
  adviceCard; // adviceCard from which were moving from to get the summary.

  const AdviceSummaryScreen({super.key, required this.adviceCard});

  /// Gets checklist template linked to adviceCard
  /// The advice card's checklistTemplateId should match a ChecklistTemplate id.
  ChecklistTemplate? _findChecklistTemplate() {
    for (final template in defaultChecklistTemplates) {
      if (template.id == adviceCard.checklistTemplateId) {
        return template;
      }
    }

    return null; // add error message
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(
      context,
    )!; // should never be null because we shouldn't ever call something we haven't put in localization .arbs

    final title = lookupLocalizedText(
      l10n,
      adviceCard.titleKey,
    ); // lookup title from localization

    final summary = lookupLocalizedText(
      l10n,
      adviceCard.summaryKey,
    ); // lookup summary from localization

    final checklistTemplate =
        _findChecklistTemplate(); // find matching checklist template

    return Scaffold(
      appBar: AppBar(title: Text(title)), // Title of topic

      floatingActionButton:
          checklistTemplate ==
              null // show no button if not checklist template or show plus button to route to checklist screen
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                // Call ChecklistProvider and make a new saved checklist from a template
                final savedChecklist = await context
                    .read<ChecklistProvider>()
                    .saveFromTemplate(checklistTemplate);

                // Prevent using BuildContext after async gap
                if (!context.mounted) {
                  return;
                }

                // Snackbar gives user a success message
                // https://docs.flutter.dev/cookbook/design/snackbars
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(l10n.saved)));

                // Route user to ChecklistEditScreen after saving checklist
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChecklistEditScreen(checklistId: savedChecklist.id),
                  ),
                );
              },
              icon: const Icon(Icons.add), // button
              label: Text(l10n.saveChecklist),
            ),

      body: Padding(
        // 16 pixels of padding then show summary text
        padding: const EdgeInsets.all(16),

        child: Text(summary, style: Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
