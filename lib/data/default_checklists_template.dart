import '../models/checklist_item.dart';
import '../models/checklist_template.dart';

// Stores the default checklist templates used by the app.
//
// These are not the user's saved checklists.
// When the user taps the plus button on an advice summary screen,
// the app creates a SavedChecklist copy from one of these templates.

final List<ChecklistTemplate> defaultChecklistTemplates = [
  ChecklistTemplate(
    id: 'ask_for_translator',

    titleKey: 'askForTranslatorTitle',

    descriptionKey: 'askForTranslatorDescription',

    itemsList: [
      ChecklistItem(
        id: 'ask_before_appointment',

        textKey: 'askForTranslatorItemAskBeforeAppointment',
      ),

      ChecklistItem(
        id: 'say_preferred_language',

        textKey: 'askForTranslatorItemSayPreferredLanguage',
      ),

      ChecklistItem(
        id: 'confirm_free_service',

        textKey: 'askForTranslatorItemConfirmFreeService',
      ),

      ChecklistItem(
        id: 'ask_for_translator_at_front_desk',

        textKey: 'askForTranslatorItemAskFrontDesk',
      ),
    ],
  ),

  ChecklistTemplate(
    id: 'prepare_for_appointment',
    titleKey: 'prepareForAppointmentTitle',
    descriptionKey: 'prepareForAppointmentDescription',
    itemsList: [
      ChecklistItem(
        id: 'write_symptoms',
        textKey: 'prepareForAppointmentItemWriteSymptoms',
      ),
      ChecklistItem(
        id: 'write_questions',
        textKey: 'prepareForAppointmentItemWriteQuestions',
      ),
      ChecklistItem(
        id: 'bring_medications',
        textKey: 'prepareForAppointmentItemBringMedications',
      ),
      ChecklistItem(
        id: 'plan_transportation',
        textKey: 'prepareForAppointmentItemPlanTransportation',
      ),
    ],
  ),

  ChecklistTemplate(
    id: 'call_clinic',
    titleKey: 'callClinicTitle',
    descriptionKey: 'callClinicDescription',
    itemsList: [
      ChecklistItem(id: 'write_reason', textKey: 'callClinicItemWriteReason'),
      ChecklistItem(
        id: 'ask_available_times',
        textKey: 'callClinicItemAskAvailableTimes',
      ),
      ChecklistItem(id: 'ask_cost', textKey: 'callClinicItemAskCost'),
      ChecklistItem(
        id: 'confirm_address',
        textKey: 'callClinicItemConfirmAddress',
      ),
    ],
  ),
  ChecklistTemplate(
    id: 'understand_insurance',
    titleKey: 'understandInsuranceTitle',
    descriptionKey: 'understandInsuranceDescription',
    itemsList: [
      ChecklistItem(
        id: 'find_insurance_card',
        textKey: 'understandInsuranceItemFindCard',
      ),
      ChecklistItem(
        id: 'call_member_services',
        textKey: 'understandInsuranceItemCallMemberServices',
      ),
      ChecklistItem(
        id: 'ask_in_network',
        textKey: 'understandInsuranceItemAskInNetwork',
      ),
      ChecklistItem(
        id: 'ask_copay',
        textKey: 'understandInsuranceItemAskCopay',
      ),
    ],
  ),
  ChecklistTemplate(
    id: 'urgent_care',
    titleKey: 'urgentCareTitle',
    descriptionKey: 'urgentCareDescription',
    itemsList: [
      ChecklistItem(
        id: 'check_emergency',
        textKey: 'urgentCareItemCheckEmergency',
      ),
      ChecklistItem(id: 'bring_id', textKey: 'urgentCareItemBringId'),
      ChecklistItem(
        id: 'bring_insurance',
        textKey: 'urgentCareItemBringInsurance',
      ),
      ChecklistItem(
        id: 'write_symptoms',
        textKey: 'urgentCareItemWriteSymptoms',
      ),
    ],
  ),

  ChecklistTemplate(
    id: 'what_to_bring',
    titleKey: 'whatToBringTitle',
    descriptionKey: 'whatToBringDescription',
    itemsList: [
      ChecklistItem(id: 'photo_id', textKey: 'whatToBringItemPhotoId'),
      ChecklistItem(
        id: 'insurance_card',
        textKey: 'whatToBringItemInsuranceCard',
      ),
      ChecklistItem(
        id: 'medication_list',
        textKey: 'whatToBringItemMedicationList',
      ),
      ChecklistItem(id: 'questions', textKey: 'whatToBringItemQuestions'),
    ],
  ),
];
