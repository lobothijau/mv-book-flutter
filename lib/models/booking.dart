enum Species { cat, dog, goat, bunny, turtle, snake, fish, bird }

extension SpeciesExtension on Species {
  String get label {
    switch (this) {
      case Species.cat:
        return 'Cat';
      case Species.dog:
        return 'Dog';
      case Species.goat:
        return 'Goat';
      case Species.bunny:
        return 'Bunny';
      case Species.turtle:
        return 'Turtle';
      case Species.snake:
        return 'Snake';
      case Species.fish:
        return 'Fish';
      case Species.bird:
        return 'Bird';
    }
  }

  String get emoji {
    switch (this) {
      case Species.cat:
        return '🐱';
      case Species.dog:
        return '🐕';
      case Species.goat:
        return '🐐';
      case Species.bunny:
        return '🐰';
      case Species.turtle:
        return '🐢';
      case Species.snake:
        return '🐍';
      case Species.fish:
        return '🐟';
      case Species.bird:
        return '🐦';
    }
  }

  IconLabel get iconLabel => IconLabel(emoji, label);
}

class IconLabel {
  final String icon;
  final String label;
  const IconLabel(this.icon, this.label);
}

class Pet {
  final String id;
  final String name;
  final Species species;
  final String ownerId;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.ownerId,
  });
}

class User {
  final String id;
  final String phone;
  final String email;
  final String name;
  final List<Pet> pets;

  const User({
    required this.id,
    required this.phone,
    required this.email,
    required this.name,
    required this.pets,
  });
}

class Clinic {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;

  const Clinic({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}

class Vet {
  final String id;
  final String name;
  final String clinicId;
  final String initials;
  final List<String> specializations;

  const Vet({
    required this.id,
    required this.name,
    required this.clinicId,
    required this.initials,
    required this.specializations,
  });
}

class TimeSlot {
  final String id;
  final String vetId;
  final String date;
  final String startTime;
  final String endTime;
  final bool isAvailable;

  const TimeSlot({
    required this.id,
    required this.vetId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
  });
}

class Reason {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String category;

  const Reason({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
  });
}

enum ScreenType { patient, reasons, vetSelection, otp, success }
