import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'advice_screen.dart';
import 'find_care_screen.dart';
import 'home_screen.dart';
import 'saved_checklist_screen.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

/// Manages state of the navbar
/// NavBar should at bottom of screen like:
/// HOME|ADVICE|SAVEDLISTS|FIND HEALTH CARE
class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0; // which screen we're in

  static const List<Widget> _screens = [
    HomeScreen(),
    AdviceScreen(),
    SavedChecklistScreen(),
    FindCareScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabTapped,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.homeTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.lightbulb_outline),
            selectedIcon: const Icon(Icons.lightbulb),
            label: l10n.adviceTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.checklist_outlined),
            selectedIcon: const Icon(Icons.checklist),
            label: l10n.savedChecklistsTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_hospital_outlined),
            selectedIcon: const Icon(Icons.local_hospital),
            label: l10n.findCareTab,
          ),
        ],
      ),
    );
  }
}
