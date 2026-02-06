import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../models/booking.dart';
import '../widgets/phone_field.dart';
import '../widgets/otp_field.dart';
import '../widgets/species_selector.dart';
import '../widgets/my_pet_field.dart';
import '../widgets/waterfall_step.dart';

class PatientScreen extends StatelessWidget {
  const PatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();

        final showOtp = state.phoneSubmitted && state.isExistingUser == true;
        final showMyPet = showOtp && state.otp.length == 6;
        final showSpecies =
            state.phoneSubmitted && state.isExistingUser == false;
        final showPetName = showSpecies && state.newPetSpecies != null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Let\'s get started',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Tell us about you and your pet',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 28),

            // Phone field
            PhoneField(
              value: state.phone,
              onChanged: cubit.setPhone,
              onSubmit: cubit.lookupUser,
              isLoading: state.isLookingUp,
              isVerified: state.phoneSubmitted,
            ),

            // OTP field (existing user)
            WaterfallStep(
              isVisible: showOtp,
              child: OtpField(
                value: state.otp,
                onChanged: cubit.setOtp,
              ),
            ),

            // My pets (existing user, after OTP)
            WaterfallStep(
              isVisible: showMyPet,
              child: state.existingUser != null
                  ? MyPetField(
                      pets: state.existingUser!.pets,
                      selectedPetId: state.selectedPetId,
                      onSelect: cubit.setSelectedPetId,
                    )
                  : const SizedBox.shrink(),
            ),

            // Species (new user)
            WaterfallStep(
              isVisible: showSpecies,
              child: SpeciesSelector(
                selected: state.newPetSpecies,
                onChanged: cubit.setNewPetSpecies,
              ),
            ),

            // Pet name (new user)
            WaterfallStep(
              isVisible: showPetName,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What\'s your pet\'s name?',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: cubit.setNewPetName,
                    decoration: InputDecoration(
                      hintText: 'Enter pet name',
                      prefixIcon: state.newPetSpecies != null
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                state.newPetSpecies!.emoji,
                                style: const TextStyle(fontSize: 22),
                              ),
                            )
                          : null,
                      prefixIconConstraints:
                          const BoxConstraints(minWidth: 0, minHeight: 0),
                    ),
                    textCapitalization: TextCapitalization.words,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Continue button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed:
                    state.canProceedFromPatient ? cubit.goToNextScreen : null,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Continue'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
