import 'package:flutter/material.dart';
import '../data/clinics.dart';
import '../theme/app_theme.dart';

class ClinicSelector extends StatelessWidget {
  final String? selectedClinicId;
  final ValueChanged<String?> onChanged;

  const ClinicSelector({
    super.key,
    required this.selectedClinicId,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select clinic',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedClinicId,
              isExpanded: true,
              borderRadius: BorderRadius.circular(14),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              hint: Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: AppColors.placeholder, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Choose a clinic location',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.placeholder,
                        ),
                  ),
                ],
              ),
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: AppColors.mutedForeground),
              items: clinics.map((clinic) {
                return DropdownMenuItem(
                  value: clinic.id,
                  child: Row(
                    children: [
                      const Icon(Icons.location_on,
                          color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              clinic.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              clinic.address,
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
