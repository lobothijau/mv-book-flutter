import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class PhoneField extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmit;
  final bool isLoading;
  final bool isVerified;

  const PhoneField({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onSubmit,
    this.isLoading = false,
    this.isVerified = false,
  });

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatPhone(String input) {
    var digits = input.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.startsWith('0')) {
      digits = '62${digits.substring(1)}';
    }
    if (!digits.startsWith('62') && digits.isNotEmpty) {
      digits = '62$digits';
    }
    return digits.isNotEmpty ? '+$digits' : '';
  }

  bool get _isValid {
    final digits = widget.value.replaceAll(RegExp(r'[^\d]'), '');
    return digits.length >= 10;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'We\'ll check if you have an existing account',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                autofocus: true,
                onChanged: (v) => widget.onChanged(_formatPhone(v)),
                enabled: !widget.isVerified,
                decoration: InputDecoration(
                  hintText: '812 3456 7890',
                  prefix: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      '+62',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.foreground,
                          ),
                    ),
                  ),
                  suffixIcon: widget.isVerified
                      ? const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(Icons.check_circle,
                              color: AppColors.success, size: 22),
                        )
                      : null,
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 0, minHeight: 0),
                ),
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(13),
                ],
              ),
            ),
            if (!widget.isVerified) ...[
              const SizedBox(width: 10),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed:
                      _isValid && !widget.isLoading ? widget.onSubmit : null,
                  child: widget.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Verify'),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
