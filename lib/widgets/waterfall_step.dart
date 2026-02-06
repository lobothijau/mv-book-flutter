import 'package:flutter/material.dart';

class WaterfallStep extends StatelessWidget {
  final bool isVisible;
  final Widget child;

  const WaterfallStep({
    super.key,
    required this.isVisible,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: isVisible ? 1.0 : 0.0,
        child: isVisible
            ? Padding(
                padding: const EdgeInsets.only(top: 20),
                child: child,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
