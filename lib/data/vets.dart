import '../models/booking.dart';

const vets = [
  Vet(
    id: 'ester',
    name: 'drh. Ester Sembiring',
    clinicId: 'kemang',
    initials: 'ES',
    specializations: ['General Practice', 'Surgery'],
  ),
  Vet(
    id: 'anjani',
    name: 'drh. Anjani Rajali',
    clinicId: 'kemang',
    initials: 'AR',
    specializations: ['Dermatology', 'Internal Medicine'],
  ),
  Vet(
    id: 'reynaldo',
    name: 'drh. Reynaldo Kasendra',
    clinicId: 'radio-dalam',
    initials: 'RK',
    specializations: ['Exotic Animals', 'General Practice'],
  ),
  Vet(
    id: 'piter',
    name: 'drh. Piter Kombo',
    clinicId: 'kuningan',
    initials: 'PK',
    specializations: ['Dentistry', 'Surgery'],
  ),
];

List<Vet> getVetsByClinic(String clinicId) {
  if (clinicId == 'pik') return vets;
  return vets.where((v) => v.clinicId == clinicId).toList();
}
