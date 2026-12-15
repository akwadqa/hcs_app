import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_labels.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Order summary card of the My Orders tabs.
class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({super.key, required this.order});

  static const double _shadowOpacity = 0.05;
  static const String _weekdayFormat = 'EEEE';
  static const String _dateFormat = 'dd-MM-yyyy';
  static const String _dateLocale = 'en';
  static const int _weekdayLength = 2;

  /// The location gets twice the phone's width so long area names fit.
  static const int _locationFlex = 2;

  @override
  Widget build(BuildContext context) {
    final customerPhone = order.customerPhone;
    final customerLocation = order.location;
    final numberOfCleaners = order.numberOfCleaners;
    final cleaners = order.cleaners;
    final totalNetAmount = order.totalNetAmount;
    final greyStyle = AppTextStyle.poppinsMedium14.copyWith(
      color: AppColors.cardTitleGrey,
    );

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 14.w),
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 13.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: _shadowOpacity),
            blurRadius: 8.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //? Header: order id + status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MyOrdersStrings.orderId.tr(),
                    style: AppTextStyle.poppinsSemiBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  5.verticalSpace,
                  Text(
                    order.serviceOrderId ?? '',
                    style: AppTextStyle.poppinsSemiBold14.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
              _StatusChip(status: order.status.toString()),
            ],
          ),
          10.verticalSpace,

          //? Service type + visit + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ServiceTypeChip(
                text: MyOrdersLabels.serviceType(order.serviceType ?? ''),
              ),
              Text(
                MyOrdersStrings.visit.tr(
                  args: [
                    order.visitNumber ?? '',
                    order.totalNumberOfVisits ?? '',
                  ],
                ),
                style: greyStyle,
              ),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14.sp,
                    color: AppColors.cardTitleGrey,
                  ),
                  3.horizontalSpace,
                  Text(_formatDate(order.postingDate ?? ''), style: greyStyle),
                ],
              ),
            ],
          ),
          const _CardDivider(),

          //? Customer (full width), then phone + location
          _IconInfoTile(
            icon: Icons.person_outline,
            label: MyOrdersStrings.customer.tr(),
            value: order.customerName ?? '',
          ),
          if (customerPhone != null || customerLocation != null) ...[
            12.verticalSpace,
            Row(
              children: [
                if (customerPhone != null)
                  Expanded(
                    child: _IconInfoTile(
                      icon: Icons.phone_in_talk_outlined,
                      label: MyOrdersStrings.phone.tr(),
                      value: customerPhone,
                    ),
                  )
                else
                  const Spacer(),
                if (customerLocation != null) ...[
                  8.horizontalSpace,
                  Flexible(
                    flex: _locationFlex,
                    child: _LocationChip(location: customerLocation),
                  ),
                ],
              ],
            ),
          ],
          const _CardDivider(),

          //? Supervisor + shift
          Row(
            children: [
              Expanded(
                child: _IconInfoTile(
                  icon: Icons.groups_outlined,
                  label: MyOrdersStrings.supervisor.tr(),
                  value: order.supervisorName ?? '',
                ),
              ),
              _ShiftChip(shift: order.serviceShift ?? ''),
            ],
          ),

          //? Cleaners count + cleaner names
          if (numberOfCleaners != null) ...[
            12.verticalSpace,
            _IconInfoTile(
              icon: Icons.tag,
              label: MyOrdersStrings.numberOfCleaners.tr(),
              value: numberOfCleaners.toString(),
            ),
          ],
          if (cleaners.isNotEmpty) ...[
            8.verticalSpace,
            _CleanersChips(cleaners: cleaners),
          ],
          const _CardDivider(),

          //? Total amount
          if (totalNetAmount != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                MyOrdersStrings.amountQr.tr(args: [totalNetAmount.toString()]),
                style: AppTextStyle.poppinsSemiBold14.copyWith(
                  color: AppColors.greenText,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Formats "2026-09-23" as "We, 23-09-2026", keeping the raw text if invalid.
  String _formatDate(String date) {
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return date;
    final day = DateFormat(
      _weekdayFormat,
      _dateLocale,
    ).format(parsed).substring(0, _weekdayLength);
    return '$day, ${DateFormat(_dateFormat, _dateLocale).format(parsed)}';
  }
}

class _CardDivider extends StatelessWidget {
  const _CardDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: const Divider(
        height: 1,
        thickness: 1,
        color: AppColors.cardBorderGrey,
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final Color color;
  final Widget child;

  const _Chip({required this.color, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: child,
    );
  }
}

class _IconInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _IconInfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 27.w,
          height: 27.w,
          decoration: const BoxDecoration(
            color: AppColors.lightBlueBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 15.sp, color: AppColors.primary),
        ),
        5.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyle.poppinsSemiBold12.copyWith(
                  color: AppColors.cardTitleGrey,
                ),
              ),
              7.verticalSpace,
              Text(
                value,
                style: AppTextStyle.poppinsMedium12.copyWith(
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  static const double _backgroundOpacity = 0.1;

  Color get _color {
    if (status == OrderStatus.completed.label) return AppColors.statusGreen;
    if (status == OrderStatus.pendingOutstanding.label) {
      return AppColors.statusOrange;
    }
    if (status == OrderStatus.cancelled.label) return AppColors.statusRed;
    if (status == OrderStatus.closed.label) return AppColors.statusGrey;
    return AppColors.statusBlue;
  }

  @override
  Widget build(BuildContext context) {
    final color = _color;
    return _Chip(
      color: color.withValues(alpha: _backgroundOpacity),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          3.horizontalSpace,
          Text(
            MyOrdersLabels.status(status),
            style: AppTextStyle.poppinsMedium14.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _ServiceTypeChip extends StatelessWidget {
  final String text;

  const _ServiceTypeChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return _Chip(
      color: AppColors.lavenderBackground,
      child: Text(
        text,
        style: AppTextStyle.poppinsMedium14.copyWith(
          color: AppColors.deepPurple,
        ),
      ),
    );
  }
}

class _CleanersChips extends StatelessWidget {
  final List<String> cleaners;

  const _CleanersChips({required this.cleaners});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: [
        for (final cleaner in cleaners)
          _Chip(
            color: AppColors.lightBlueBackground,
            child: Text(
              cleaner,
              style: AppTextStyle.poppinsMedium12.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }
}

class _LocationChip extends StatelessWidget {
  final String location;

  const _LocationChip({required this.location});

  @override
  Widget build(BuildContext context) {
    return _Chip(
      color: AppColors.lightPinkBackground,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on_outlined, size: 16.sp, color: AppColors.red),
          4.horizontalSpace,
          Flexible(
            child: Text(
              location,
              style: AppTextStyle.poppinsRegular14.copyWith(
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShiftChip extends StatelessWidget {
  /// Shift value as returned by the API.
  final String shift;

  const _ShiftChip({required this.shift});

  static const String _morning = 'morning';
  static const String _evening = 'evening';
  static const String _overTimeSpaced = 'over time';
  static const String _overTime = 'overtime';
  static const String _fullDay = 'full day';

  IconData get _icon {
    final lowerText = shift.toLowerCase();
    if (lowerText.contains(_morning)) return Icons.wb_sunny_outlined;
    if (lowerText.contains(_evening)) return Icons.dark_mode_outlined;
    if (lowerText.contains(_overTimeSpaced) || lowerText.contains(_overTime)) {
      return Icons.more_time;
    }
    if (lowerText.contains(_fullDay)) return Icons.light_mode_outlined;
    return Icons.schedule;
  }

  @override
  Widget build(BuildContext context) {
    return _Chip(
      color: AppColors.paleBlueBackground,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 16.sp, color: AppColors.black),
          3.horizontalSpace,
          Text(
            MyOrdersLabels.shift(shift),
            style: AppTextStyle.poppinsRegular14.copyWith(
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
