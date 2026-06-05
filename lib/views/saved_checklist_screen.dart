import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/checklist_progress_circle.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localization_lookup.dart';
import '../providers/checklist_provider.dart';
import 'checklist_edit_screen.dart';

/// Shows list of saved checklists as cards.
class SavedChecklistScreen extends StatelessWidget {
  const SavedChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final checklistProvider = context.watch<ChecklistProvider>();
    final savedChecklists = checklistProvider.savedChecklists;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.savedChecklistsTitle)),
      body: checklistProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : savedChecklists.isEmpty
          ? Center(child: Text(l10n.noSavedChecklists))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: savedChecklists.length,
              itemBuilder: (context, index) {
                final checklist = savedChecklists[index];

                final checkedCount = checklist.itemsList
                    .where((item) => item.isCheck)
                    .length;

                final totalCount = checklist.itemsList.length;

                return ChecklistCard(
                  title: lookupLocalizedText(l10n, checklist.titleKey),
                  subtitle: lookupLocalizedText(l10n, checklist.descriptionKey),
                  checkedCount: checkedCount,
                  totalCount: totalCount,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ChecklistEditScreen(checklistId: checklist.id),
                      ),
                    );
                  },
                  onDelete: () {
                    checklistProvider.deleteChecklist(checklist.id);
                  },
                );
              },
            ),
    );
  }
}

/// Reusable card widget for a saved checklist.
///
/// Localization should be handled by parent view.
class ChecklistCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final int checkedCount;
  final int totalCount;

  const ChecklistCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onDelete,
    required this.checkedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: ChecklistProgressCircle(
          checkedCount: checkedCount,
          totalCount: totalCount,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: IconButton(
          onPressed: onDelete,
          icon: const Icon(Icons.delete),
          tooltip: 'Delete checklist',
        ),
        onTap: onTap,
      ),
    );
  }
}
