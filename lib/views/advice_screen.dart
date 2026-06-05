import 'package:flutter/material.dart';
import '../data/advice_cards.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localization_lookup.dart';
import 'advice_summary_screen.dart';

/// Shows the list of advice topic in Advice tab
///
/// Each advice card is pulled from data/advice_cards.dart
/// Tapping a card opens the advice summary screen

class AdviceScreen extends StatelessWidget {
  const AdviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(
      context,
    )!; // use ! flag because we know our localization keys won't be null.

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.adviceTitle, // example: calling the localization don't need to use the localization_helper here
        ),
      ),
      body: ListView.builder(
        // make the list of advice cards
        itemCount: adviceCards.length,
        itemBuilder: (context, index) {
          final card = adviceCards[index];
          final String title = lookupLocalizedText(
            l10n,
            card.titleKey, // helper needed because titleKey etc. from data file links to localization .arb
          );

          return _AdviceCard(
            title: title,
            onTap: () {
              // move to summary screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AdviceSummaryScreen(
                    adviceCard: card,
                  ), // route to summary screen on tap
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Reusuable card widget for one advice topic.
///
/// Localization and text should be handled in appropriate view

class _AdviceCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap; // pass in fnction in view

  const _AdviceCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
