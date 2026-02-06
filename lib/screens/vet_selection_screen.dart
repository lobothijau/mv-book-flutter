import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../data/vets.dart';
import '../models/booking.dart';
import '../widgets/clinic_selector.dart';
import '../widgets/date_selector.dart';
import '../widgets/vet_card.dart';

class VetSelectionScreen extends StatelessWidget {
  const VetSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();
        final vetList = state.selectedClinicId != null
            ? getVetsByClinic(state.selectedClinicId!)
            : <Vet>[];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your vet',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Select a clinic, date, and time for your appointment',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),

            // Clinic selector
            ClinicSelector(
              selectedClinicId: state.selectedClinicId,
              onChanged: cubit.setSelectedClinicId,
            ),

            if (state.selectedClinicId != null) ...[
              const SizedBox(height: 20),

              // Date selector
              DateSelector(
                selectedDate: state.selectedDate,
                onChanged: cubit.setSelectedDate,
              ),

              const SizedBox(height: 20),

              // Vet cards
              Text(
                'Available veterinarians',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              ...vetList.map((vet) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: VetCard(
                    vet: vet,
                    selectedDate: state.selectedDate,
                    isSelected: state.selectedVetId == vet.id,
                    selectedTimeSlotId: state.selectedTimeSlotId,
                    onSelectVet: () => cubit.setSelectedVetId(vet.id),
                    onSelectTimeSlot: cubit.setSelectedTimeSlotId,
                  ),
                );
              }),
            ],

            const SizedBox(height: 24),

            // Navigation buttons
            Row(
              children: [
                SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    onPressed: cubit.goToPreviousScreen,
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back, size: 18),
                        SizedBox(width: 6),
                        Text('Back'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: state.canProceedFromVetSelection
                          ? cubit.goToNextScreen
                          : null,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.isExistingUser == true
                              ? 'Confirm Booking'
                              : 'Continue'),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
