import '../models/booking.dart';

const reasons = [
  Reason(
    id: 'vaccination',
    name: 'Vaccination',
    description: 'Annual vaccines, boosters, and preventive shots',
    icon: '💉',
    category: 'Preventive Care',
  ),
  Reason(
    id: 'checkup',
    name: 'General Checkup',
    description: 'Routine health examination and wellness check',
    icon: '🩺',
    category: 'Preventive Care',
  ),
  Reason(
    id: 'grooming',
    name: 'Grooming',
    description: 'Bath, haircut, nail trimming, and ear cleaning',
    icon: '✂️',
    category: 'Grooming',
  ),
  Reason(
    id: 'dental',
    name: 'Dental Care',
    description: 'Teeth cleaning, dental examination, and oral health',
    icon: '🦷',
    category: 'Dental',
  ),
  Reason(
    id: 'skin-issue',
    name: 'Skin Issues',
    description: 'Rashes, allergies, itching, and skin conditions',
    icon: '⚠️',
    category: 'Medical',
  ),
  Reason(
    id: 'digestive',
    name: 'Digestive Problems',
    description: 'Vomiting, diarrhea, appetite changes',
    icon: '🍽️',
    category: 'Medical',
  ),
  Reason(
    id: 'injury',
    name: 'Injury/Wound',
    description: 'Cuts, wounds, sprains, and physical injuries',
    icon: '🩹',
    category: 'Emergency',
  ),
  Reason(
    id: 'surgery',
    name: 'Surgery Consultation',
    description: 'Pre-surgery consultation and surgical procedures',
    icon: '🏥',
    category: 'Surgery',
  ),
  Reason(
    id: 'neutering',
    name: 'Spay/Neuter',
    description: 'Sterilization surgery for pets',
    icon: '❤️',
    category: 'Surgery',
  ),
  Reason(
    id: 'deworming',
    name: 'Deworming',
    description: 'Internal parasite treatment and prevention',
    icon: '🐛',
    category: 'Preventive Care',
  ),
  Reason(
    id: 'flea-tick',
    name: 'Flea & Tick Treatment',
    description: 'External parasite treatment and prevention',
    icon: '🛡️',
    category: 'Preventive Care',
  ),
  Reason(
    id: 'eye-issue',
    name: 'Eye Problems',
    description: 'Eye infections, discharge, and vision issues',
    icon: '👁️',
    category: 'Medical',
  ),
];

const reasonCategories = [
  'All',
  'Preventive Care',
  'Medical',
  'Grooming',
  'Dental',
  'Surgery',
  'Emergency',
];
