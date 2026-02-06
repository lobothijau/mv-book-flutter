import '../models/booking.dart';

class SpeciesOption {
  final Species id;
  final String name;
  final String emoji;

  const SpeciesOption({
    required this.id,
    required this.name,
    required this.emoji,
  });
}

const speciesOptions = [
  SpeciesOption(id: Species.cat, name: 'Cat', emoji: '🐱'),
  SpeciesOption(id: Species.dog, name: 'Dog', emoji: '🐕'),
  SpeciesOption(id: Species.goat, name: 'Goat', emoji: '🐐'),
  SpeciesOption(id: Species.bunny, name: 'Bunny', emoji: '🐰'),
  SpeciesOption(id: Species.turtle, name: 'Turtle', emoji: '🐢'),
  SpeciesOption(id: Species.snake, name: 'Snake', emoji: '🐍'),
  SpeciesOption(id: Species.fish, name: 'Fish', emoji: '🐟'),
  SpeciesOption(id: Species.bird, name: 'Bird', emoji: '🐦'),
];
