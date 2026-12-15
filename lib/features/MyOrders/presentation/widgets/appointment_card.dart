import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/order_details_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_labels.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/share_to_whatsapp.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// One staff appointment log, with a button to share the visit to WhatsApp.
class AppointmentCard extends ConsumerWidget {
  final Appointment appointmentData;
  final String serviceOrderID;

  const AppointmentCard({
    super.key,
    required this.appointmentData,
    required this.serviceOrderID,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderDetails = ref.watch(
      orderDetailsControllerProvider.select((state) => state.details.value),
    );

    return Stack(
      children: [
        Card(
          color: AppColors.white,
          shadowColor: AppColors.transparent,
          elevation: 0,
          margin: EdgeInsets.symmetric(vertical: 18.h, horizontal: 24.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 18.w),
            child: Column(
              children: [
                if (appointmentData.logStatus == OrderStatus.cancelled.label)
                  const _CanceledChip(),
                AppoinmentInfoRow(
                  MyOrdersStrings.driverStatusLabel.tr(),
                  value: appointmentData.driverStatus,
                  image: Assets.images.driverStatus.path,
                ),
                AppoinmentInfoRow(
                  MyOrdersStrings.serviceTypeLabel.tr(),
                  value: MyOrdersLabels.serviceType(
                    appointmentData.serviceType,
                  ),
                  image: Assets.images.serviceType.path,
                ),
                AppoinmentInfoRow(
                  MyOrdersStrings.dateLabel.tr(),
                  value: appointmentData.date,
                  image: Assets.images.date.path,
                ),
                AppoinmentInfoRow(
                  MyOrdersStrings.employeeNameLabel.tr(),
                  value: appointmentData.employeeName,
                  image: Assets.images.employeeName.path,
                ),
                AppoinmentInfoRow(
                  MyOrdersStrings.supervisorNameLabel.tr(),
                  value: appointmentData.supervisorName,
                  image: Assets.images.employeeName.path,
                ),
              ],
            ),
          ),
        ),
        PositionedDirectional(
          end: 30,
          top: 20,
          child: ShareToWhatsApp(
            serviceOrderId: serviceOrderID,
            orderDetails: orderDetails,
            appointment: appointmentData,
          ),
        ),
      ],
    );
  }
}

class _CanceledChip extends StatelessWidget {
  const _CanceledChip();

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        MyOrdersStrings.canceled.tr(),
        style: AppTextStyle.poppinsBold12.copyWith(
          color: AppColors.materialRed,
        ),
      ),
      backgroundColor: AppColors.ordersRed50,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
    );
  }
}

/// Icon + title + value row of [AppointmentCard]. Hidden when [value] is null.
class AppoinmentInfoRow extends StatelessWidget {
  final String? title;
  final String? value;
  final Widget? widget;
  final String image;

  const AppoinmentInfoRow(
    this.title, {
    super.key,
    this.value,
    this.widget,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final value = this.value;
    if (value == null) return const SizedBox();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (title != null)
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  SizedBox(
                    height: 15.sp,
                    width: 15.sp,
                    child: SvgPicture.asset(image, height: 15.sp, width: 15.sp),
                  ),
                  11.horizontalSpace,
                  Text(
                    title,
                    softWrap: true,
                    style: AppTextStyle.poppinsMedium14,
                  ),
                ],
              ),
            ),
          SizedBox(width: 16.w),
          Expanded(
            flex: 2,
            child:
                widget ??
                Text(
                  value,
                  softWrap: true,
                  style: AppTextStyle.poppinsMedium12.copyWith(
                    color: AppColors.greyText,
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
