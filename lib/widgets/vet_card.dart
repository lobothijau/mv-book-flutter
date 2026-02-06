import 'package:flutter/material.dart';
import '../data/timeslots.dart';
import '../models/booking.dart';
import '../theme/app_theme.dart';

class VetCard extends StatefulWidget {
  final Vet vet;
  final DateTime selectedDate;
  final bool isSelected;
  final String? selectedTimeSlotId;
  final VoidCallback onSelectVet;
  final ValueChanged<String?> onSelectTimeSlot;

  const VetCard({
    super.key,
    required this.vet,
    required this.selectedDate,
    required this.isSelected,
    this.selectedTimeSlotId,
    required this.onSelectVet,
    required this.onSelectTimeSlot,
  });

  @override
  State<VetCard> createState() => _VetCardState();
}

class _VetCardState extends State<VetCard> with SingleTickerProviderStateMixin {
  late List<TimeSlot> _timeSlots;

  @override
  void initState() {
    super.initState();
    _timeSlots = getTimeSlotsForVet(widget.vet.id, widget.selectedDate);
  }

  @override
  void didUpdateWidget(VetCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate ||
        oldWidget.vet.id != widget.vet.id) {
      _timeSlots = getTimeSlotsForVet(widget.vet.id, widget.selectedDate);
    }
  }

  int get _availableCount => _timeSlots.where((s) => s.isAvailable).length;

  // Generate a consistent color for the vet avatar
  Color get _avatarColor {
    final colors = [
      const Color(0xFF007AB4),
      const Color(0xFF6366F1),
      const Color(0xFFEC4899),
      const Color(0xFF14B8A6),
    ];
    final index = widget.vet.id.hashCode % colors.length;
    return colors[index.abs()];
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onSelectVet,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: widget.isSelected ? AppColors.primary : AppColors.borderLight,
            width: widget.isSelected ? 2 : 1,
          ),
          boxShadow: widget.isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            // Vet header
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Avatar circle with initials
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          _avatarColor,
                          _avatarColor.withValues(alpha: 0.7),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.vet.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.vet.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                color: widget.isSelected
                                    ? AppColors.primary
                                    : AppColors.foreground,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.vet.specializations.join(' / '),
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.mutedForeground,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  // Available count badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _availableCount > 0
                          ? AppColors.successLight
                          : AppColors.warningLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$_availableCount slots',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _availableCount > 0
                                ? AppColors.success
                                : AppColors.warning,
                            fontWeight: FontWeight.w700,
                            fontSize: 11,
                          ),
                    ),
                  ),
                ],
              ),
            ),

            // Time slots (visible when selected)
            if (widget.isSelected) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(height: 1, color: AppColors.borderLight),
                    const SizedBox(height: 12),
                    Text(
                      'Available time slots',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.mutedForeground,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _timeSlots.map((slot) {
                        final isSlotSelected =
                            widget.selectedTimeSlotId == slot.id;

                        return GestureDetector(
                          onTap: slot.isAvailable
                              ? () => widget.onSelectTimeSlot(
                                  isSlotSelected ? null : slot.id)
                              : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: isSlotSelected
                                  ? const LinearGradient(
                                      colors: [
                                        AppColors.gradientStart,
                                        AppColors.gradientEnd,
                                      ],
                                    )
                                  : null,
                              color: isSlotSelected
                                  ? null
                                  : slot.isAvailable
                                      ? Colors.white
                                      : AppColors.muted,
                              borderRadius: BorderRadius.circular(10),
                              border: isSlotSelected
                                  ? null
                                  : Border.all(
                                      color: slot.isAvailable
                                          ? AppColors.border
                                          : Colors.transparent,
                                    ),
                              boxShadow: isSlotSelected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary
                                            .withValues(alpha: 0.2),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              slot.startTime,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: isSlotSelected
                                        ? Colors.white
                                        : slot.isAvailable
                                            ? AppColors.foreground
                                            : AppColors.placeholder,
                                    fontWeight: isSlotSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    decoration: slot.isAvailable
                                        ? null
                                        : TextDecoration.lineThrough,
                                  ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
