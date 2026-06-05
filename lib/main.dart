import 'package:carehelp/database/app_database.dart';
import 'package:carehelp/services/api_keys.dart';
import 'package:carehelp/services/geoapify_service.dart';
import 'package:carehelp/services/location_service.dart';
import 'package:carehelp/views/nav_bar.dart';
import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart'; // for localizations ANYTIME WE ADD THINGS TO THE .arb WE need to run <flutter gen-l10n> in terminal
// and also add cases to the helper in ./l10n/localization_lookup.dart

import 'package:provider/provider.dart';

import 'providers/checklist_provider.dart';
import 'providers/care_location_provider.dart';
import 'providers/localization_provider.dart';

/// Models store IDs and localization keys.
// ARB files store actual English/Spanish text.
// Widgets convert keys into localized text.
// Providers manage state, not language text.

void main() {
  runApp(
    /// uncomment as we implement more and more
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocalizationProvider()),

        ChangeNotifierProvider(
          create: (_) =>
              ChecklistProvider(database: AppDatabase())..loadSavedChecklists(),
        ),

        // Provides healthcare location search state to FindCareScreen.
        ChangeNotifierProvider(
          create: (_) => CareLocationProvider(
            geoapifyService: GeoapifyService(apiKey: geoapifyApiKey),
            locationService: LocationService(),
          ),
        ),
      ],
      child: const CareHelp(),
    ),
  );
}

class CareHelp extends StatelessWidget {
  const CareHelp({super.key});

  // // USE FOR TESTING w/out localization provider
  @override
  Widget build(BuildContext context) {
    final localizationProvider = context.watch<LocalizationProvider>();

    return MaterialApp(
      title: 'CareHelp',

      debugShowCheckedModeBanner: false,

      // force light mode styling
      themeMode: ThemeMode.light,

      locale: localizationProvider.locale,

      localizationsDelegates: AppLocalizations.localizationsDelegates,

      supportedLocales: AppLocalizations.supportedLocales,

      // App theme styling
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB39DDB)),

        scaffoldBackgroundColor: const Color(0xFFF6F1FA),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE6D9F5),
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),

        cardTheme: CardThemeData(
          color: const Color(0xFFF1E8FA),
          elevation: 3,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFD8C4F0),
          foregroundColor: Colors.black,
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFFEFE7F8),
          indicatorColor: const Color(0xFFD8C4F0),

          labelTextStyle: const WidgetStatePropertyAll(
            TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),

        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFFB39DDB);
            }

            return Colors.white;
          }),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD8C4F0),
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),

        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),

          titleMedium: TextStyle(fontWeight: FontWeight.w600),

          bodyLarge: TextStyle(fontSize: 16),
        ),
      ),

      home: const NavBar(),
    );
  }
}
