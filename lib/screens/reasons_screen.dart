import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../data/reasons.dart' as data;
import '../widgets/reason_card.dart';
import '../theme/app_theme.dart';

class ReasonsScreen extends StatelessWidget {
  const ReasonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();

        final filteredReasons = state.selectedCategory == 'All'
            ? data.reasons
            : data.reasons
                .where((r) => r.category == state.selectedCategory)
                .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What brings you in?',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Select one or more reasons for your visit',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),

            // Category chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: data.reasonCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = data.reasonCategories[index];
                  final isSelected = state.selectedCategory == category;

                  return GestureDetector(
                    onTap: () => cubit.setSelectedCategory(category),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  AppColors.gradientStart,
                                  AppColors.gradientEnd,
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? null
                            : Border.all(color: AppColors.borderLight),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        category,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.mutedForeground,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Reasons list
            ...filteredReasons.map((reason) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ReasonCard(
                  reason: reason,
                  isSelected: state.selectedReasons.contains(reason.id),
                  onTap: () => cubit.toggleReason(reason.id),
                ),
              );
            }),

            // Selected count
            if (state.selectedReasons.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                '${state.selectedReasons.length} reason${state.selectedReasons.length > 1 ? 's' : ''} selected',
                style: Theme.of(context).textTheme.labelLarge,
              ),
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
                      onPressed: state.canProceedFromReasons
                          ? cubit.goToNextScreen
                          : null,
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
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
