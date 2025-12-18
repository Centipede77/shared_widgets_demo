import 'package:flutter/material.dart';

enum AppButtonType { online, filled, defaultType }

class AppButton extends StatelessWidget {
  final Color? backgroundColor;
  final String label;
  final Color? labelColor;
  final VoidCallback? onPressed;
  final AppButtonType type;

  const AppButton({
    super.key,
    this.backgroundColor,
    required this.label,
    this.labelColor,
    required this.onPressed,
    this.type = AppButtonType.defaultType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolvedBg = backgroundColor ?? theme.colorScheme.primary;
    final resolvedLabelColor =
        labelColor ?? (type == AppButtonType.online ? theme.colorScheme.primary : Colors.white);

    switch (type) {
      case AppButtonType.online:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: resolvedLabelColor,
            side: BorderSide(color: resolvedLabelColor, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(label),
        );

      case AppButtonType.filled:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: resolvedBg,
            foregroundColor: resolvedLabelColor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: Text(label),
        );

      case AppButtonType.defaultType:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: Text(
            label,
            style: TextStyle(color: resolvedLabelColor),
          ),
        );
    }
  }
}
