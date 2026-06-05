/// Shows one saved checklist and lets the user check/uncheck items.
///
/// This screen receives a checklistId from another screen.
/// It uses ChecklistProvider to find and update the saved checklist.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/checklist_progress_circle.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localization_lookup.dart';
import '../providers/checklist_provider.dart';

/// Shows one saved checklist and lets the user check/uncheck items.
class ChecklistEditScreen extends StatelessWidget {
  final String checklistId;

  const ChecklistEditScreen({super.key, required this.checklistId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final checklistProvider = context.watch<ChecklistProvider>();
    final checklist = checklistProvider.getChecklistById(checklistId);

    if (checklist == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Checklist')),
        body: const Center(child: Text('Checklist not found.')),
      );
    }

    final checkedCount = checklist.itemsList
        .where((item) => item.isCheck)
        .length;
    final totalCount = checklist.itemsList.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(lookupLocalizedText(l10n, checklist.titleKey)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in checklist.itemsList)
            _ChecklistItemTile(
              text: lookupLocalizedText(l10n, item.textKey),
              isCheck: item.isCheck,
              onChanged: (_) {
                checklistProvider.toggleItem(checklist.id, item.id);
              },
            ),
          Center(
            child: ChecklistProgressCircle(
              checkedCount: checkedCount,
              totalCount: totalCount,
              size: 96,
              strokeWidth: 8,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '$checkedCount of $totalCount completed',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Text(
            lookupLocalizedText(l10n, checklist.descriptionKey),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// Reusable row for one checklist item.
/// Localization is handled by parent.
class _ChecklistItemTile extends StatelessWidget {
  final String text;
  final bool isCheck;
  final ValueChanged<bool?> onChanged;

  const _ChecklistItemTile({
    required this.text,
    required this.isCheck,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(text),
      value: isCheck,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}
