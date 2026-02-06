import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../theme/app_theme.dart';

class BookingProgress extends StatelessWidget {
  final ScreenType currentScreen;

  const BookingProgress({super.key, required this.currentScreen});

  @override
  Widget build(BuildContext context) {
    if (currentScreen == ScreenType.success) {
      return const SizedBox.shrink();
    }

    const screens = ScreenType.values;
    final currentIndex = screens.indexOf(currentScreen);

    return Row(
      children: List.generate(screens.length, (index) {
        final isCompleted = index < currentIndex;
        final isCurrent = index == currentIndex;

        Color color;
        if (isCompleted) {
          color = AppColors.primary;
        } else if (isCurrent) {
          color = AppColors.primary.withValues(alpha: 0.45);
        } else {
          color = AppColors.muted;
        }

        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 4,
            margin: EdgeInsets.only(right: index < screens.length - 1 ? 4 : 0),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
