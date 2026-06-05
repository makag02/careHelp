# CareHelp

CareHelp is a Flutter healthcare access app. It is not a medical advice app. The app helps users prepare for appointments, save checklists, and find nearby healthcare locations.

## How to Run

Before running the app, make sure Flutter dependencies are installed:

Type in terminal <flutter pub get>

NOTE: This app was only tested on an Android device and does not work with Web Browsers.

## API Key Setup

Although it's normal practice to not include API keys in repo, since our key is free and repo is private, we pushed our key to the repo.

## Localization Setup

Whenever ARB localization files are changed, run:

flutter gen-l10n
python tools/localization_builder.py

NOTE: The python helper is not necessary but eliminates tedious work.

## To run on an Android device or emulator:

Connect your phone to your PC with dev mode enabled on phone or pull up your Android VM.

Navigate to where ./carehelp folder is stored
Type in terminal <flutter run>



## SPEC needs
Apply at least 6 of the following:
Accessing phone sensors (force, GPS, etc. - more than tapping the screen)`d used for location services.`
Querying web services using APIs. `d uses geoapify to get map markers and location info for our map`
Drawing with Canvas, e.g. for custom UI widgets/components `d progress bar for checklists cards`
Gesture Detection using more than just onTap and variants such as onDoubleTap (combining onPan* and other methods is expected for credit here) `maybe incorporate a mixture of undo/redo and longpresses?`
Undo and Redo `can undo checklists maybe`?
Data persistence `d`
Internationalization `d`


## Navbar
Navbar at bottome controls the views for main app sections:
   HomeScreen(),
   AdviceScreen(),
   SavedChecklistScreen(),
   FindCareScreen(),

## Advice Flow

AdviceScreen user taps advice card-> AdviceSummaryScreen user taps plus button -> ChecklistProvider.saveFromTemplate(...) -> saved checklist appears later in SavedChecklistScreen

AdviceScreen shows the list of advice cards from:
data/advice_cards.dart

Each advice card has a checklistTemplateId.

AdviceSummaryScreen uses that checklistTemplateId to find the matching checklist from:

data/default_checklists_template.dart

## Checklist Flow

SavedChecklistScreen user taps saved checklist -> ChecklistEditScreen user checks/unchecks items-> ChecklistProvider.toggleItem(...)

ChecklistProvider manages saved checklists in memory for now. we want to add Drift db after everythings done.

## Data and Localization
Models and data files do not store direct text but use localization keys instead.

Example:
AdviceCardData(
  id: 'setup_appointment',
  titleKey: 'setupAppointmentTitle',
  summaryKey: 'setupAppointmentSummary',
  checklistTemplateId: 'setup_appointment',
)

The text is actually in .arb files:
lib/l10n/app_en.arb
lib/l10n/app_es.arb

We have a helper file:
lib/l10n/localization_lookup.dart
Which maps string keys from data/model files to generated localization getters 
because Flutter does not support calls like: l10n[card.titleKey].

ANYTIME WE ADD THINGS TO .ARB FILES:
run <flutter gen-l10n> in terminal to generate app_localization files.
add cases to the helper in ./l10n/localization_lookup.dart (possibly theres a script to automate this??)


## Checklists/ChecklistItems

The app has two types of checklists:

ChecklistTemplate: the default checklist stored in lib/data/default_checklists_template.dart

Example:
ChecklistTemplate(
  id: 'setup_appointment',
  titleKey: 'setupAppointmentTitle',
  descriptionKey: 'setupAppointmentDescription',
  itemList: [
    ChecklistItem(
      id: 'choose_care_type',
      textKey: 'setupAppointmentItemChooseCareType',
    ),
  ],
)

SavedChecklist: the user's personal copy of a checklist that's created when user taps an icon on AdviceSummaryScreen.
NOTE: ChecklistProvider manages saved checklists for now. Drift will be used after app is done so saved checklists stay saved after the app closes.

Checklist items are each individual part of a checklist

Example:

ChecklistItem(
  id: 'insurance_info',
  textKey: 'setupAppointmentItemInsuranceInfo',
  isCheck: false,
)

When user checks or unchecks an item, ChecklistProvider.toggleItem(...) updates the saved checklist
by creating updated copies of the checklist items.

## Providers

Providers manage app state and connect the views to app logic.

Views should call provider methods when the user does something, like saving a checklist or checking an item. Providers should not handle display text or localization directly.


### ChecklistProvider

ChecklistProvider manages saved checklists.

For now, it stores saved checklists in memory. Later, Drift will replace or support this storage so saved checklists stay saved after the app closes.

Main responsibilities:

Store the list of saved checklists.
Create a SavedChecklist from a ChecklistTemplate.
Toggle checklist items between checked and unchecked.
Delete saved checklists.
Notify views when saved checklist data changes.

### Localization provider
Localization provider should manage the apps selected languate

It will store the current selected language and notify MaterialApp when user switches language. When user selects language app will rebuild with the appropriate text boxes.

Ideal flow example:

User selects Spanish-> LocalizationProvider updates the locale to Locale('es') -> 
MaterialApp rebuilds using the new locale -> 
AppLocalizations displays Spanish text

Build this after main app flow works fully

### care_location_provider
CareLocationProvider manages the Find Care screen state.

It connects the UI to LocationService and GeoapifyService.

Main responsibilities:

Store the user's current latitude and longitude.
Store nearby healthcare locations returned from Geoapify.
Track whether locations are currently loading.
Store an error message if location permission or the Geoapify request fails.
Notify the UI when location data changes.

Ideal flow example:

User taps Use my location
CareLocationProvider.loadNearbyCareLocationsFromGps() runs  
LocationService gets the user's GPS coordinates  
GeoapifyService searches for nearby healthcare locations  
CareLocationProvider stores the returned locations  
FindCareScreen rebuilds and shows the map with healthcare markers

The provider does not directly build the map or display UI. It only manages state. FindCareScreen and CareMapView read the provider data and decide what to display.

## GEOAPIFY
The app uses Geoapify for the Find Care feature.

Geoapify is used in two ways:

Map tiles
Places API

### Map Tiles

Geoapify map tiles provide the background map shown in CareMapView.

The map is displayed with flutter_map, and the TileLayer requests map images from Geoapify while app runs and user navigates the map.

### Places API
Places API offers the nearby healthcare locations alongside Website And phone numbers (if provided)
