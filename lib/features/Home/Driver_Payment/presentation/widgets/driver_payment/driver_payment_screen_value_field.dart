import 'package:flutter/material.dart';

/// Text field that shows [value] and is reset whenever [value] changes.
class DriverPaymentScreenValueField extends StatelessWidget {
  const DriverPaymentScreenValueField({
    super.key,
    required this.value,
    this.enabled = true,
    this.readOnly = false,
    this.labelText,
    this.onSubmitted,
  });

  final String value;
  final bool enabled;
  final bool readOnly;
  final String? labelText;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final onSubmitted = this.onSubmitted;
    return TextFormField(
      key: ValueKey(value),
      initialValue: value,
      enabled: enabled,
      readOnly: readOnly,
      keyboardType: onSubmitted == null
          ? null
          : const TextInputType.numberWithOptions(signed: true, decimal: true),
      textInputAction: TextInputAction.done,
      onFieldSubmitted: onSubmitted,
      decoration: InputDecoration(labelText: labelText),
    );
  }
}
