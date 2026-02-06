import '../models/booking.dart';

const mockUsers = [
  User(
    id: 'user-1',
    phone: '+6281234567890',
    email: 'bagus@modernvet.co',
    name: 'Bagus',
    pets: [
      Pet(id: 'pet-1', name: 'Milo', species: Species.cat, ownerId: 'user-1'),
      Pet(id: 'pet-2', name: 'Bruno', species: Species.dog, ownerId: 'user-1'),
    ],
  ),
];

User? findUserByPhone(String phone) {
  final normalized = phone.replaceAll(RegExp(r'\s'), '');
  try {
    return mockUsers.firstWhere(
      (user) =>
          user.phone == normalized ||
          (normalized.length >= 10 &&
              user.phone.endsWith(normalized.substring(normalized.length - 10))),
    );
  } catch (_) {
    return null;
  }
}
