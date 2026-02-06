import 'package:equatable/equatable.dart';
import '../models/booking.dart';

class BookingState extends Equatable {
  // Patient
  final String phone;
  final bool? isExistingUser;
  final String otp;
  final String? selectedPetId;
  final User? existingUser;
  final Species? newPetSpecies;
  final String newPetName;
  final bool phoneSubmitted;
  final bool isLookingUp;

  // Reasons
  final List<String> selectedReasons;
  final String selectedCategory;

  // Vet Selection
  final String? selectedClinicId;
  final DateTime selectedDate;
  final String? selectedVetId;
  final String? selectedTimeSlotId;

  // Navigation
  final ScreenType currentScreen;

  const BookingState({
    this.phone = '',
    this.isExistingUser,
    this.otp = '',
    this.selectedPetId,
    this.existingUser,
    this.newPetSpecies,
    this.newPetName = '',
    this.phoneSubmitted = false,
    this.isLookingUp = false,
    this.selectedReasons = const [],
    this.selectedCategory = 'All',
    this.selectedClinicId,
    required this.selectedDate,
    this.selectedVetId,
    this.selectedTimeSlotId,
    this.currentScreen = ScreenType.patient,
  });

  factory BookingState.initial() => BookingState(selectedDate: DateTime.now());

  BookingState copyWith({
    String? phone,
    bool? Function()? isExistingUser,
    String? otp,
    String? Function()? selectedPetId,
    User? Function()? existingUser,
    Species? Function()? newPetSpecies,
    String? newPetName,
    bool? phoneSubmitted,
    bool? isLookingUp,
    List<String>? selectedReasons,
    String? selectedCategory,
    String? Function()? selectedClinicId,
    DateTime? selectedDate,
    String? Function()? selectedVetId,
    String? Function()? selectedTimeSlotId,
    ScreenType? currentScreen,
  }) {
    return BookingState(
      phone: phone ?? this.phone,
      isExistingUser:
          isExistingUser != null ? isExistingUser() : this.isExistingUser,
      otp: otp ?? this.otp,
      selectedPetId:
          selectedPetId != null ? selectedPetId() : this.selectedPetId,
      existingUser:
          existingUser != null ? existingUser() : this.existingUser,
      newPetSpecies:
          newPetSpecies != null ? newPetSpecies() : this.newPetSpecies,
      newPetName: newPetName ?? this.newPetName,
      phoneSubmitted: phoneSubmitted ?? this.phoneSubmitted,
      isLookingUp: isLookingUp ?? this.isLookingUp,
      selectedReasons: selectedReasons ?? this.selectedReasons,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedClinicId:
          selectedClinicId != null ? selectedClinicId() : this.selectedClinicId,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedVetId:
          selectedVetId != null ? selectedVetId() : this.selectedVetId,
      selectedTimeSlotId: selectedTimeSlotId != null
          ? selectedTimeSlotId()
          : this.selectedTimeSlotId,
      currentScreen: currentScreen ?? this.currentScreen,
    );
  }

  bool get canProceedFromPatient {
    if (isExistingUser == true) {
      return otp.length == 6 && selectedPetId != null;
    }
    if (isExistingUser == false) {
      return newPetSpecies != null && newPetName.trim().isNotEmpty;
    }
    return false;
  }

  bool get canProceedFromReasons => selectedReasons.isNotEmpty;

  bool get canProceedFromVetSelection =>
      selectedClinicId != null &&
      selectedVetId != null &&
      selectedTimeSlotId != null;

  @override
  List<Object?> get props => [
        phone,
        isExistingUser,
        otp,
        selectedPetId,
        existingUser,
        newPetSpecies,
        newPetName,
        phoneSubmitted,
        isLookingUp,
        selectedReasons,
        selectedCategory,
        selectedClinicId,
        selectedDate,
        selectedVetId,
        selectedTimeSlotId,
        currentScreen,
      ];
}
