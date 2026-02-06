import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/users.dart';
import '../models/booking.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  BookingCubit() : super(BookingState.initial());

  void setPhone(String phone) => emit(state.copyWith(phone: phone));

  Future<void> lookupUser() async {
    emit(state.copyWith(isLookingUp: true));
    await Future.delayed(const Duration(milliseconds: 500));

    final user = findUserByPhone(state.phone);
    if (user != null) {
      emit(state.copyWith(
        isExistingUser: () => true,
        existingUser: () => user,
        phoneSubmitted: true,
        isLookingUp: false,
      ));
    } else {
      emit(state.copyWith(
        isExistingUser: () => false,
        existingUser: () => null,
        phoneSubmitted: true,
        isLookingUp: false,
      ));
    }
  }

  void setOtp(String otp) => emit(state.copyWith(otp: otp));

  void setSelectedPetId(String? petId) =>
      emit(state.copyWith(selectedPetId: () => petId));

  void setNewPetSpecies(Species? species) =>
      emit(state.copyWith(newPetSpecies: () => species));

  void setNewPetName(String name) => emit(state.copyWith(newPetName: name));

  void toggleReason(String reasonId) {
    final reasons = List<String>.from(state.selectedReasons);
    if (reasons.contains(reasonId)) {
      reasons.remove(reasonId);
    } else {
      reasons.add(reasonId);
    }
    emit(state.copyWith(selectedReasons: reasons));
  }

  void setSelectedCategory(String category) =>
      emit(state.copyWith(selectedCategory: category));

  void setSelectedClinicId(String? clinicId) => emit(state.copyWith(
        selectedClinicId: () => clinicId,
        selectedVetId: () => null,
        selectedTimeSlotId: () => null,
      ));

  void setSelectedDate(DateTime date) => emit(state.copyWith(
        selectedDate: date,
        selectedTimeSlotId: () => null,
      ));

  void setSelectedVetId(String? vetId) => emit(state.copyWith(
        selectedVetId: () => vetId,
        selectedTimeSlotId: () => null,
      ));

  void setSelectedTimeSlotId(String? timeSlotId) =>
      emit(state.copyWith(selectedTimeSlotId: () => timeSlotId));

  void goToScreen(ScreenType screen) =>
      emit(state.copyWith(currentScreen: screen));

  void goToNextScreen() {
    switch (state.currentScreen) {
      case ScreenType.patient:
        emit(state.copyWith(currentScreen: ScreenType.reasons));
        break;
      case ScreenType.reasons:
        emit(state.copyWith(currentScreen: ScreenType.vetSelection));
        break;
      case ScreenType.vetSelection:
        if (state.isExistingUser == true) {
          emit(state.copyWith(currentScreen: ScreenType.success));
        } else {
          emit(state.copyWith(currentScreen: ScreenType.otp));
        }
        break;
      case ScreenType.otp:
        emit(state.copyWith(currentScreen: ScreenType.success));
        break;
      case ScreenType.success:
        break;
    }
  }

  void goToPreviousScreen() {
    switch (state.currentScreen) {
      case ScreenType.patient:
        break;
      case ScreenType.reasons:
        emit(state.copyWith(currentScreen: ScreenType.patient));
        break;
      case ScreenType.vetSelection:
        emit(state.copyWith(currentScreen: ScreenType.reasons));
        break;
      case ScreenType.otp:
        emit(state.copyWith(currentScreen: ScreenType.vetSelection));
        break;
      case ScreenType.success:
        break;
    }
  }

  void reset() => emit(BookingState.initial());
}
