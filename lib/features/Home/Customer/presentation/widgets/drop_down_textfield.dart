import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/features/Home/Customer/presentation/utils/customer_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class DropDownField extends StatelessWidget {
  final bool enabled;
  final List<String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;

  /// Text shown for an item. Defaults to the item itself.
  final String Function(String item)? itemLabel;

  const DropDownField({
    super.key,
    this.enabled = true,
    required this.items,
    this.value,
    this.onChanged,
    this.itemLabel,
  });

  static const double _radius = 8;
  static const int _elevation = 8;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isDense: true,
      iconEnabledColor: AppColors.blackText,
      borderRadius: BorderRadius.circular(_radius),
      elevation: _elevation,
      items: [
        for (final item in items)
          DropdownMenuItem(
            value: item,
            child: Text(
              itemLabel?.call(item) ?? item,
              style: AppTextStyle.instrumentSansRegular14,
            ),
          ),
      ],
      decoration: InputDecoration(
        hintText: CustomerStrings.select.tr(),
        isDense: true,
        enabled: enabled,
        fillColor: enabled ? AppColors.white : AppColors.unSelectedGrey,
      ),
      style: AppTextStyle.instrumentSansRegular14,
      onChanged: enabled ? onChanged : null,
    );
  }
}
