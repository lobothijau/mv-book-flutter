import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../data/clinics.dart' as data_clinics;
import '../data/vets.dart' as data_vets;
import '../data/reasons.dart' as data_reasons;
import '../data/timeslots.dart';
import '../models/booking.dart';
import '../theme/app_theme.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();

        final clinic = data_clinics.clinics
            .where((c) => c.id == state.selectedClinicId)
            .firstOrNull;
        final vet = data_vets.vets
            .where((v) => v.id == state.selectedVetId)
            .firstOrNull;
        final selectedReasons = data_reasons.reasons
            .where((r) => state.selectedReasons.contains(r.id))
            .toList();
        final timeSlots = vet != null
            ? getTimeSlotsForVet(vet.id, state.selectedDate)
            : <TimeSlot>[];
        final timeSlot = timeSlots
            .where((ts) => ts.id == state.selectedTimeSlotId)
            .firstOrNull;

        String petName;
        String? petEmoji;
        if (state.isExistingUser == true && state.existingUser != null) {
          final pet = state.existingUser!.pets
              .where((p) => p.id == state.selectedPetId)
              .firstOrNull;
          petName = pet?.name ?? 'Your pet';
          petEmoji = pet?.species.emoji;
        } else {
          petName = state.newPetName.isNotEmpty ? state.newPetName : 'Your pet';
          petEmoji = state.newPetSpecies?.emoji;
        }

        return Column(
          children: [
            const SizedBox(height: 20),

            // Success icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.success.withValues(alpha: 0.15),
                    AppColors.success.withValues(alpha: 0.05),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 44,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Booking Confirmed!',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppColors.success,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'We\'ve sent a confirmation to ${state.phone}',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),

            // Booking summary card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _SummaryRow(
                    icon: Icons.pets,
                    label: 'Pet',
                    value: '${petEmoji ?? ''} $petName',
                  ),
                  const _SummaryDivider(),
                  _SummaryRow(
                    icon: Icons.person,
                    label: 'Veterinarian',
                    value: vet?.name ?? '',
                  ),
                  const _SummaryDivider(),
                  _SummaryRow(
                    icon: Icons.location_on,
                    label: 'Location',
                    value: clinic?.name ?? '',
                    subtitle: clinic?.address,
                  ),
                  const _SummaryDivider(),
                  _SummaryRow(
                    icon: Icons.calendar_today,
                    label: 'Date',
                    value: DateFormat('EEEE, MMMM d, yyyy')
                        .format(state.selectedDate),
                  ),
                  const _SummaryDivider(),
                  _SummaryRow(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: timeSlot != null
                        ? '${timeSlot.startTime} - ${timeSlot.endTime}'
                        : '',
                  ),
                  const _SummaryDivider(),
                  _SummaryRow(
                    icon: Icons.medical_services,
                    label: 'Reasons',
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: selectedReasons.map((r) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            r.name,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: cubit.reset,
                child: const Text('Book Another Appointment'),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final String? subtitle;
  final Widget? child;

  const _SummaryRow({
    required this.icon,
    required this.label,
    this.value,
    this.subtitle,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.placeholder,
                    ),
              ),
              const SizedBox(height: 2),
              if (child != null)
                child!
              else ...[
                Text(
                  value ?? '',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryDivider extends StatelessWidget {
  const _SummaryDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Divider(
        height: 1,
        color: AppColors.borderLight.withValues(alpha: 0.5),
      ),
    );
  }
}
