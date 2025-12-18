import 'package:flutter/material.dart';

class AppSelect<T> extends StatelessWidget {
  final String? label;
  final String? hint;

  final bool enabled;

  final List<T> items;
  final String Function(T) itemLabel;

  final T? value;
  final void Function(T?)? onChanged;

  final String? Function(T?)? validator;

  const AppSelect({
    super.key,
    this.label,
    this.hint,
    this.enabled = true,
    required this.items,
    required this.itemLabel,
    required this.value,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items
          .map(
            (e) => DropdownMenuItem<T>(
              value: e,
              child: Text(itemLabel(e)),
            ),
          )
          .toList(),
      onChanged: enabled ? onChanged : null,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
