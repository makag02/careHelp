// Stores the list of advice cards shown in the Advice tab.

// Each card links to a checklist.

import '../models/advice_card_data.dart';

const List<AdviceCardData> adviceCards = [
  AdviceCardData(
    id: 'ask_for_translator_card',
    titleKey: 'askForTranslatorTitle',
    summaryKey: 'askForTranslatorSummary',
    checklistTemplateId: 'ask_for_translator',
  ),

  AdviceCardData(
    id: 'prepare_for_appointment_card',
    titleKey: 'prepareForAppointmentTitle',
    summaryKey: 'prepareForAppointmentSummary',
    checklistTemplateId: 'prepare_for_appointment',
  ),

  AdviceCardData(
    id: 'call_clinic_card',
    titleKey: 'callClinicTitle',
    summaryKey: 'callClinicSummary',
    checklistTemplateId: 'call_clinic',
  ),

  AdviceCardData(
    id: 'understand_insurance_card',
    titleKey: 'understandInsuranceTitle',
    summaryKey: 'understandInsuranceSummary',
    checklistTemplateId: 'understand_insurance',
  ),

  AdviceCardData(
    id: 'what_to_bring_card',
    titleKey: 'whatToBringTitle',
    summaryKey: 'whatToBringSummary',
    checklistTemplateId: 'what_to_bring',
  ),
];
