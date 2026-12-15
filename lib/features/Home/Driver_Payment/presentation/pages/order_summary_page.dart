import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/order_summary/order_summary_page_visit_card.dart';
import 'package:hcs/features/Home/Employees/data/models/order_summary.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Packages: visit-by-visit summary before payment.
@RoutePage()
class OrderSummaryPage extends StatelessWidget {
  final OrderSummary order;

  const OrderSummaryPage({super.key, required this.order});

  static const double _padding = 16;
  static const double _buttonHeight = 50;
  static const double _buttonRadius = 12;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: DriverPaymentStrings.orderSummary.tr(),
        hasBackArrow: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(_padding),
        children: [
          for (final visit in order.visits)
            OrderSummaryPageVisitCard(
              visit: visit,
              orderShiftType: order.shiftType,
            ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(_padding),
        color: AppColors.white,
        child: SizedBox(
          width: double.infinity,
          height: _buttonHeight,
          child: ElevatedButton(
            onPressed: () => context.pushRoute(const DriverPaymentRoute()),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.summaryAccentBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_buttonRadius),
              ),
            ),
            child: Text(
              DriverPaymentStrings.submitOrder.tr(),
              style: AppTextStyle.poppinsBold16.copyWith(
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
