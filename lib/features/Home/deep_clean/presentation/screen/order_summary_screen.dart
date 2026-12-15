import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_controller.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/order_summary/order_summary_screen_item_card.dart';
import 'package:hcs/features/Home/deep_clean/presentation/widgets/order_summary/order_summary_screen_totals_card.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class OrderSummaryScreen extends ConsumerWidget {
  const OrderSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deepCleanControllerProvider);
    final notifier = ref.read(deepCleanControllerProvider.notifier);
    final services = state.chosenServices;

    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: true,
        title: DeepCleanStrings.orderSummary.tr(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                DeepCleanStrings.selectedServices.tr(
                  args: ['${services.length}'],
                ),
                style: AppTextStyle.poppinsMedium16.copyWith(
                  color: AppColors.black,
                ),
              ),
            ),
            16.verticalSpace,
            Expanded(
              child: ListView.separated(
                itemCount: services.length,
                separatorBuilder: (_, _) => 12.verticalSpace,
                itemBuilder: (context, i) {
                  final service = services[i];
                  return OrderSummaryScreenItemCard(
                    item: service,
                    qty: state.qtyFor(service.itemCode),
                    onDelete: () =>
                        notifier.removeChosenService(service.itemCode),
                  );
                },
              ),
            ),
            12.verticalSpace,
            OrderSummaryScreenTotalsCard(
              totalServices: services.length,
              subtotal: state.subtotal,
              total: state.subtotal,
            ),
            16.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    title: DeepCleanStrings.back.tr(),
                    onPressed: () => context.maybePop(),
                  ),
                ),
                12.horizontalSpace,
                Expanded(
                  child: CustomButton(
                    title: DeepCleanStrings.createOrder.tr(),
                    onPressed: services.isEmpty
                        ? null
                        : () => context.pushRoute(DriverPaymentRoute()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
