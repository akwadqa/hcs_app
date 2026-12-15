import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/availability_strings.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// A form field that shows a date picker when tapped,
/// but looks just like a TextFormField with a trailing icon.
class DateFormField extends StatefulWidget {
  /// Label or hint for the field (not shown). Defaults to the translated
  /// [AvailabilityStrings.selectDate].
  final String? labelText;

  /// Called when the user selects a date.
  final ValueChanged<DateTime>? onDateSelected;

  /// Optional initial date to show in the picker / field.
  final DateTime? initialDate;

  /// Earliest date selectable.
  final DateTime firstDate;

  /// Latest date selectable.
  final DateTime lastDate;

  static const int _lastYear = 2100;

  DateFormField({
    super.key,
    this.labelText,
    this.onDateSelected,
    this.initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) : firstDate = firstDate ?? DateTime.now(),
       lastDate = lastDate ?? DateTime(_lastYear);

  @override
  DateFormFieldState createState() => DateFormFieldState();
}

class DateFormFieldState extends State<DateFormField> {
  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const double _iconSize = 16;

  late final TextEditingController _controller;
  DateTime? _pickedDate;

  @override
  void initState() {
    super.initState();
    final initialDate = widget.initialDate;
    _pickedDate = initialDate;
    _controller = TextEditingController(
      text: initialDate == null
          ? ''
          : DateFormat(_apiDateFormat).format(initialDate),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    final chosen = await showDatePicker(
      context: context,
      initialDate: _pickedDate ?? DateTime.now(),
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
    );
    if (chosen == null || !mounted) return;
    setState(() {
      _pickedDate = chosen;
      _controller.text = DateFormat(_apiDateFormat).format(chosen);
    });
    widget.onDateSelected?.call(chosen);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr(AppStrings.date), style: AppTextStyle.poppinsMedium16),
        8.verticalSpace,
        TextFormField(
          controller: _controller,
          readOnly: true,
          onTap: _onTap,
          decoration: InputDecoration(
            suffixIcon: Assets.images.calendar.svg(
              width: _iconSize,
              height: _iconSize,
              fit: BoxFit.scaleDown,
            ),
            border: const OutlineInputBorder(),
          ),
          validator: (s) => (s == null || s.isEmpty)
              ? AvailabilityStrings.pleaseSelectDate.tr()
              : null,
        ),
      ],
    );
  }
}
