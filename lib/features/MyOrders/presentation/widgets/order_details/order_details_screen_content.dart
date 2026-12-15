import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_labels.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/info_row.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/map_button.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Scrollable body of the order details screen.
class OrderDetailsScreenContent extends StatelessWidget {
  const OrderDetailsScreenContent({
    super.key,
    required this.serviceOrderID,
    required this.details,
  });

  static const int _withoutCleaningSupplies = 0;
  static const String _daysSeparator = ',';
  static const String _employeesSeparator = ',\n';

  final String serviceOrderID;
  final OrderDetails details;

  @override
  Widget build(BuildContext context) {
    final customer = details.customer;
    final locationUrl = customer?.locationUrl;
    final serviceType = details.serviceType;
    final shiftType = details.shiftType;
    final days = details.days;
    final paymentMethod = details.methodOfPayment;
    final note = details.note;
    final totalNetAmount = details.totalNetAmount;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 17.h, horizontal: 26.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              serviceOrderID,
              style: AppTextStyle.poppinsSemiBold20.copyWith(
                color: AppColors.blueTitle,
              ),
            ),
          ),
          16.verticalSpace,
          InfoRow(MyOrdersStrings.customer.tr(), value: customer?.customerName),
          InfoRow(MyOrdersStrings.area.tr(), value: customer?.location),
          InfoRow(MyOrdersStrings.zone.tr(), value: customer?.zone),
          InfoRow(
            MyOrdersStrings.location.tr(),
            widget: locationUrl != null
                ? MapPreviewCard(
                    lcoationUrl: locationUrl,
                    locationName: customer?.location ?? locationUrl,
                  )
                : null,
            value: locationUrl,
          ),
          const _SectionDivider(),
          InfoRow(
            AppStrings.serviceType.tr(),
            value: serviceType == null
                ? null
                : MyOrdersLabels.serviceType(serviceType),
          ),
          InfoRow(
            AppStrings.shiftType.tr(),
            value: shiftType == null ? null : MyOrdersLabels.shift(shiftType),
          ),
          if (days != null && days.isNotEmpty)
            InfoRow(
              MyOrdersStrings.workDays.tr(),
              value: days.join(_daysSeparator),
            ),
          InfoRow(AppStrings.date.tr(), value: details.date),
          const _SectionDivider(),
          InfoRow(
            MyOrdersStrings.employeesName.tr(),
            value: details.staffAppointment?.join(_employeesSeparator) ?? '',
          ),
          InfoRow(
            AppStrings.driverName.tr(),
            value: details.driver?.driverName,
          ),
          const _SectionDivider(),
          InfoRow(AppStrings.discountType.tr(), value: details.discountType),
          InfoRow(
            AppStrings.discountPercentage.tr(),
            value: details.discountPercentage?.toString(),
          ),
          InfoRow(
            AppStrings.paymentMethod.tr(),
            value: paymentMethod == null
                ? null
                : MyOrdersLabels.paymentMethod(paymentMethod),
          ),
          const _SectionDivider(),
          if (note != null && note.isNotEmpty)
            InfoRow(AppStrings.note.tr(), value: note),
          InfoRow(
            MyOrdersStrings.cleaningSupply.tr(),
            value: details.withCleaningSupplies == _withoutCleaningSupplies
                ? AppStrings.no.tr()
                : AppStrings.yes.tr(),
          ),
          InfoRow(
            AppStrings.outstandingAmount.tr(),
            value: details.outstandingAmount?.toString(),
          ),
          24.verticalSpace,
          if (totalNetAmount != null)
            Center(
              child: Text(
                MyOrdersStrings.amountQr.tr(args: [totalNetAmount.toString()]),
                style: AppTextStyle.poppinsBold20.copyWith(
                  color: AppColors.green,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: const Divider(height: 0.1, color: AppColors.dividerGrey),
    );
  }
}
