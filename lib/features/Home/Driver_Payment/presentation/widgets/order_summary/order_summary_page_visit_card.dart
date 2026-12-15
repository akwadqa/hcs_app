import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/features/Home/Employees/data/models/order_summary.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/extenssions/int_extenssion.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// One package visit: category, date, shift and employees.
class OrderSummaryPageVisitCard extends StatelessWidget {
  const OrderSummaryPageVisitCard({
    super.key,
    required this.visit,
    required this.orderShiftType,
  });

  static const String _datePattern = 'E, dd-MM-yyyy';
  static const String _partTimePrefix = 'Part';
  static const double _bottomMargin = 20;
  static const double _radius = 16;
  static const double _shadowAlpha = 0.05;
  static const double _shadowBlur = 8;
  static const Offset _shadowOffset = Offset(0, 3);
  static const double _padding = 18;
  static const double _badgeHorizontalPadding = 20;
  static const double _badgeVerticalPadding = 10;
  static const double _badgeRadius = 8;
  static const double _dividerHeight = 8;
  static const double _employeeSpacing = 4;

  final VisitSummary visit;

  /// Shift of the whole order; for Part Time the visit's sub-shift is added.
  final String orderShiftType;

  String get _shiftLabel {
    final visitShift = ShiftType.labelKeyFor(visit.shiftType).tr();
    if (!orderShiftType.startsWith(_partTimePrefix)) return visitShift;
    return '${ShiftType.labelKeyFor(orderShiftType).tr()} - $visitShift';
  }

  @override
  Widget build(BuildContext context) {
    final valueStyle = AppTextStyle.poppinsBold14.copyWith(
      color: AppColors.grayishCharcoal,
    );
    return Container(
      margin: const EdgeInsets.only(bottom: _bottomMargin),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: _shadowAlpha),
            blurRadius: _shadowBlur,
            offset: _shadowOffset,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(_padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.serviceCategory.tr(),
                  style: AppTextStyle.poppinsExtraBold14.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: _badgeHorizontalPadding,
                    vertical: _badgeVerticalPadding,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.summaryCardBackground,
                    borderRadius: BorderRadius.circular(_badgeRadius),
                  ),
                  child: Text(
                    DriverPaymentStrings.visitNumber.tr(
                      args: ['${visit.visitNumber}'],
                    ),
                    style: AppTextStyle.poppinsBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            6.verticalSpace,
            Text(
              ServiceCategory.labelKeyFor(visit.serviceCategory).tr(),
              style: valueStyle,
            ),
            10.verticalSpace,
            const Divider(height: _dividerHeight, color: AppColors.primary),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.shiftType.tr(),
                  style: AppTextStyle.poppinsExtraBold15.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  DateFormat(_datePattern).format(visit.date),
                  style: valueStyle,
                ),
              ],
            ),
            6.verticalSpace,
            Text(_shiftLabel, style: valueStyle),
            12.verticalSpace,
            Text(
              AppStrings.employees.tr(),
              style: AppTextStyle.poppinsExtraBold15.copyWith(
                color: AppColors.primary,
              ),
            ),
            6.verticalSpace,
            for (final employee in visit.employees)
              Padding(
                padding: const EdgeInsets.only(bottom: _employeeSpacing),
                child: Text(
                  employee.employeeName,
                  style: AppTextStyle.poppinsMedium14,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
