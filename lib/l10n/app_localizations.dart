import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Healthcare Access'**
  String get appTitle;

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @adviceTab.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get adviceTab;

  /// No description provided for @savedChecklistsTab.
  ///
  /// In en, this message translates to:
  /// **'Saved Checklists'**
  String get savedChecklistsTab;

  /// No description provided for @findCareTab.
  ///
  /// In en, this message translates to:
  /// **'Find Care'**
  String get findCareTab;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Get help finding care'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare for appointments, save checklists, and find nearby healthcare locations.'**
  String get homeSubtitle;

  /// No description provided for @adviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointment Help'**
  String get adviceTitle;

  /// No description provided for @adviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'General help for scheduling and preparing for care.'**
  String get adviceSubtitle;

  /// No description provided for @savedChecklistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Checklists'**
  String get savedChecklistsTitle;

  /// No description provided for @noSavedChecklists.
  ///
  /// In en, this message translates to:
  /// **'No saved checklists yet.'**
  String get noSavedChecklists;

  /// No description provided for @goToAdviceToSave.
  ///
  /// In en, this message translates to:
  /// **'Go to Advice to save one.'**
  String get goToAdviceToSave;

  /// No description provided for @findCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Health Care'**
  String get findCareTitle;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @updateLocation.
  ///
  /// In en, this message translates to:
  /// **'Update Location'**
  String get updateLocation;

  /// No description provided for @nearbyClinics.
  ///
  /// In en, this message translates to:
  /// **'Nearby clinics'**
  String get nearbyClinics;

  /// No description provided for @loadingLocations.
  ///
  /// In en, this message translates to:
  /// **'Loading nearby healthcare locations...'**
  String get loadingLocations;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied.'**
  String get locationPermissionDenied;

  /// No description provided for @emergencyNotice.
  ///
  /// In en, this message translates to:
  /// **'If this is a medical emergency, call 911 or go to the nearest emergency room.'**
  String get emergencyNotice;

  /// No description provided for @saveChecklist.
  ///
  /// In en, this message translates to:
  /// **'Save checklist'**
  String get saveChecklist;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @unsaveChecklist.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get unsaveChecklist;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @distanceAway.
  ///
  /// In en, this message translates to:
  /// **'miles away'**
  String get distanceAway;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @askForTranslatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for a Translator'**
  String get askForTranslatorTitle;

  /// No description provided for @askForTranslatorSummary.
  ///
  /// In en, this message translates to:
  /// **'You can ask for language help before or during a healthcare visit.\nAny Healthcare center that recieves federal funds should have translator services available.'**
  String get askForTranslatorSummary;

  /// No description provided for @askForTranslatorDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist to help request a translator or interpreter for your appointment.'**
  String get askForTranslatorDescription;

  /// No description provided for @askForTranslatorItemAskBeforeAppointment.
  ///
  /// In en, this message translates to:
  /// **'Ask for an interpreter when scheduling the appointment'**
  String get askForTranslatorItemAskBeforeAppointment;

  /// No description provided for @askForTranslatorItemSayPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Tell the clinic what language you prefer'**
  String get askForTranslatorItemSayPreferredLanguage;

  /// No description provided for @askForTranslatorItemConfirmFreeService.
  ///
  /// In en, this message translates to:
  /// **'Ask if interpreter services are free'**
  String get askForTranslatorItemConfirmFreeService;

  /// No description provided for @askForTranslatorItemAskFrontDesk.
  ///
  /// In en, this message translates to:
  /// **'Ask the front desk for an interpreter when you arrive'**
  String get askForTranslatorItemAskFrontDesk;

  /// No description provided for @doctorVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor Visit Checklist'**
  String get doctorVisitTitle;

  /// No description provided for @doctorVisitSummary.
  ///
  /// In en, this message translates to:
  /// **'Learn what to bring and prepare before seeing a doctor.'**
  String get doctorVisitSummary;

  /// No description provided for @bringId.
  ///
  /// In en, this message translates to:
  /// **'Bring your ID'**
  String get bringId;

  /// No description provided for @insuranceCard.
  ///
  /// In en, this message translates to:
  /// **'Bring your insurance card'**
  String get insuranceCard;

  /// No description provided for @writeSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Write down your symptoms'**
  String get writeSymptoms;

  /// No description provided for @medicationList.
  ///
  /// In en, this message translates to:
  /// **'Bring your medication list'**
  String get medicationList;

  /// No description provided for @prepareForAppointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare for an Appointment'**
  String get prepareForAppointmentTitle;

  /// No description provided for @prepareForAppointmentSummary.
  ///
  /// In en, this message translates to:
  /// **'Get ready before your visit so you can explain your needs clearly.'**
  String get prepareForAppointmentSummary;

  /// No description provided for @prepareForAppointmentDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist before your appointment to organize symptoms, questions, medications, and transportation.'**
  String get prepareForAppointmentDescription;

  /// No description provided for @prepareForAppointmentItemWriteSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Write down your symptoms and when they started'**
  String get prepareForAppointmentItemWriteSymptoms;

  /// No description provided for @prepareForAppointmentItemWriteQuestions.
  ///
  /// In en, this message translates to:
  /// **'Write down questions you want to ask'**
  String get prepareForAppointmentItemWriteQuestions;

  /// No description provided for @prepareForAppointmentItemBringMedications.
  ///
  /// In en, this message translates to:
  /// **'Bring a list of medications you take'**
  String get prepareForAppointmentItemBringMedications;

  /// No description provided for @prepareForAppointmentItemPlanTransportation.
  ///
  /// In en, this message translates to:
  /// **'Plan how you will get to and from the appointment'**
  String get prepareForAppointmentItemPlanTransportation;

  /// No description provided for @callClinicTitle.
  ///
  /// In en, this message translates to:
  /// **'Call a Clinic'**
  String get callClinicTitle;

  /// No description provided for @callClinicSummary.
  ///
  /// In en, this message translates to:
  /// **'Prepare what to say before calling a clinic or healthcare office.'**
  String get callClinicSummary;

  /// No description provided for @callClinicDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist before calling a clinic to ask about appointments, cost, location, and next steps.'**
  String get callClinicDescription;

  /// No description provided for @callClinicItemWriteReason.
  ///
  /// In en, this message translates to:
  /// **'Write down the reason you are calling'**
  String get callClinicItemWriteReason;

  /// No description provided for @callClinicItemAskAvailableTimes.
  ///
  /// In en, this message translates to:
  /// **'Ask what appointment times are available'**
  String get callClinicItemAskAvailableTimes;

  /// No description provided for @callClinicItemAskCost.
  ///
  /// In en, this message translates to:
  /// **'Ask about cost or payment options'**
  String get callClinicItemAskCost;

  /// No description provided for @callClinicItemConfirmAddress.
  ///
  /// In en, this message translates to:
  /// **'Confirm the clinic address and arrival time'**
  String get callClinicItemConfirmAddress;

  /// No description provided for @understandInsuranceTitle.
  ///
  /// In en, this message translates to:
  /// **'Understand Insurance'**
  String get understandInsuranceTitle;

  /// No description provided for @understandInsuranceSummary.
  ///
  /// In en, this message translates to:
  /// **'Know what to ask about coverage before scheduling care.'**
  String get understandInsuranceSummary;

  /// No description provided for @understandInsuranceDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist to ask basic insurance questions before a healthcare visit.'**
  String get understandInsuranceDescription;

  /// No description provided for @understandInsuranceItemFindCard.
  ///
  /// In en, this message translates to:
  /// **'Find your insurance card or member information'**
  String get understandInsuranceItemFindCard;

  /// No description provided for @understandInsuranceItemCallMemberServices.
  ///
  /// In en, this message translates to:
  /// **'Call the member services number on your card'**
  String get understandInsuranceItemCallMemberServices;

  /// No description provided for @understandInsuranceItemAskInNetwork.
  ///
  /// In en, this message translates to:
  /// **'Ask if the clinic is in-network'**
  String get understandInsuranceItemAskInNetwork;

  /// No description provided for @understandInsuranceItemAskCopay.
  ///
  /// In en, this message translates to:
  /// **'Ask what your copay or visit cost may be'**
  String get understandInsuranceItemAskCopay;

  /// No description provided for @whatToBringTitle.
  ///
  /// In en, this message translates to:
  /// **'What to Bring to an Appointment'**
  String get whatToBringTitle;

  /// No description provided for @whatToBringSummary.
  ///
  /// In en, this message translates to:
  /// **'Make sure you have important items before a healthcare visit.'**
  String get whatToBringSummary;

  /// No description provided for @whatToBringDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist to prepare the items you may need for a healthcare appointment.'**
  String get whatToBringDescription;

  /// No description provided for @whatToBringItemPhotoId.
  ///
  /// In en, this message translates to:
  /// **'Photo ID'**
  String get whatToBringItemPhotoId;

  /// No description provided for @whatToBringItemInsuranceCard.
  ///
  /// In en, this message translates to:
  /// **'Insurance card or payment information'**
  String get whatToBringItemInsuranceCard;

  /// No description provided for @whatToBringItemMedicationList.
  ///
  /// In en, this message translates to:
  /// **'List of medications and allergies'**
  String get whatToBringItemMedicationList;

  /// No description provided for @whatToBringItemQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions or notes for the provider'**
  String get whatToBringItemQuestions;

  /// No description provided for @urgentCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare for Urgent Care'**
  String get urgentCareTitle;

  /// No description provided for @urgentCareSummary.
  ///
  /// In en, this message translates to:
  /// **'Know what to bring and when to seek emergency help.'**
  String get urgentCareSummary;

  /// No description provided for @urgentCareDescription.
  ///
  /// In en, this message translates to:
  /// **'Use this checklist before going to urgent care. If this is a medical emergency, call 911 or go to the nearest emergency room.'**
  String get urgentCareDescription;

  /// No description provided for @urgentCareItemCheckEmergency.
  ///
  /// In en, this message translates to:
  /// **'Check if symptoms may need emergency care'**
  String get urgentCareItemCheckEmergency;

  /// No description provided for @urgentCareItemBringId.
  ///
  /// In en, this message translates to:
  /// **'Bring a photo ID'**
  String get urgentCareItemBringId;

  /// No description provided for @urgentCareItemBringInsurance.
  ///
  /// In en, this message translates to:
  /// **'Bring your insurance card if you have one'**
  String get urgentCareItemBringInsurance;

  /// No description provided for @urgentCareItemWriteSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Write down symptoms, injuries, or concerns if possible'**
  String get urgentCareItemWriteSymptoms;

  /// No description provided for @urgentCareItemTransportation.
  ///
  /// In en, this message translates to:
  /// **'If in life or death situation call an Ambulance, If not getting a ride through a friend or a rideshare app may be cheaper'**
  String get urgentCareItemTransportation;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
