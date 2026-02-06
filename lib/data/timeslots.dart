import 'dart:math';
import 'package:intl/intl.dart';
import '../models/booking.dart';

final _random = Random(42);

const _times = [
  '09:00', '09:30', '10:00', '10:30', '11:00', '11:30',
  '13:00', '13:30', '14:00', '14:30', '15:00', '15:30',
  '16:00', '16:30',
];

List<TimeSlot> getTimeSlotsForVet(String vetId, DateTime date) {
  final dateStr = DateFormat('yyyy-MM-dd').format(date);
  final seed = vetId.hashCode ^ dateStr.hashCode;
  final rng = Random(seed);

  return List.generate(_times.length, (index) {
    final time = _times[index];
    final parts = time.split(':').map(int.parse).toList();
    final endMinutes = parts[1] + 30;
    final endTime = endMinutes >= 60
        ? '${(parts[0] + 1).toString().padLeft(2, '0')}:${(endMinutes - 60).toString().padLeft(2, '0')}'
        : '${parts[0].toString().padLeft(2, '0')}:${endMinutes.toString().padLeft(2, '0')}';

    return TimeSlot(
      id: '$vetId-$dateStr-$index',
      vetId: vetId,
      date: dateStr,
      startTime: time,
      endTime: endTime,
      isAvailable: rng.nextDouble() > 0.3,
    );
  });
}

List<DateTime> getAvailableDates() {
  final today = DateTime.now();
  return List.generate(14, (i) => today.add(Duration(days: i)));
}
