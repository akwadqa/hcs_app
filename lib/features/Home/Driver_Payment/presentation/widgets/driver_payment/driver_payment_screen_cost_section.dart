import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/discount_dropdown.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_value_field.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/yes_no_answer.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/row_error_widget.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Discount, total cost and cleaning supplies. Nothing is shown while the
/// discount types load.
class DriverPaymentScreenCostSection extends ConsumerWidget {
  const DriverPaymentScreenCostSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discountTypes = ref.watch(
      driversPaymentControllerProvider.select((state) => state.discountType),
    );

    return switch (discountTypes) {
      AsyncData(:final value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DriverPaymentScreenDiscount(discounts: value),
          16.verticalSpace,
          const _DriverPaymentScreenTotalCost(),
          10.verticalSpace,
          const _DriverPaymentScreenCleaningSupplies(),
          10.verticalSpace,
          const _DriverPaymentScreenFeesField(),
        ],
      ),
      AsyncError() => SimpleErrorWidget(
        onTap: ref
            .read(driversPaymentControllerProvider.notifier)
            .getDiscountType,
      ),
      AsyncLoading() => const SizedBox.shrink(),
    };
  }
}

class _DriverPaymentScreenDiscount extends ConsumerWidget {
  const _DriverPaymentScreenDiscount({required this.discounts});

  final List<Discount> discounts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDiscount = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.selectedDiscount,
      ),
    );
    final discountPercentage = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.discountPercentage,
      ),
    );
    final notifier = ref.read(driversPaymentControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DiscountDropdown(
          items: discounts,
          selectedItem: selectedDiscount,
          onSelected: (discount) =>
              Future(() => notifier.selectDiscount(discount)),
        ),
        if (selectedDiscount != null) ...[
          16.verticalSpace,
          Text(
            AppStrings.discountPercentage.tr(),
            style: AppTextStyle.poppinsMedium16,
          ),
          8.verticalSpace,
          DriverPaymentScreenValueField(
            value: '$discountPercentage',
            enabled: selectedDiscount.discountPercentage != 0,
            onSubmitted: (value) =>
                notifier.calculateTotalCost(double.tryParse(value) ?? 0),
          ),
        ],
      ],
    );
  }
}

class _DriverPaymentScreenTotalCost extends ConsumerWidget {
  const _DriverPaymentScreenTotalCost();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayedTotalCost = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.displayedTotalCost,
      ),
    );
    final originalCost = ref.watch(
      driversPaymentControllerProvider.select((state) => state.originalCost),
    );
    final showsOriginalCost = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.showsOriginalCost,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.totalCost.tr(), style: AppTextStyle.poppinsMedium16),
        8.verticalSpace,
        DriverPaymentScreenValueField(
          value: '$displayedTotalCost',
          enabled: false,
        ),
        10.verticalSpace,
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: DriverPaymentStrings.totalCostLabel.tr(),
                style: AppTextStyle.poppinsMedium16,
              ),
              TextSpan(
                text: '$displayedTotalCost ',
                style: AppTextStyle.poppinsRegular16.copyWith(
                  color: AppColors.blueText,
                ),
              ),
              if (showsOriginalCost)
                TextSpan(
                  text: '$originalCost',
                  style: AppTextStyle.poppinsRegular13.copyWith(
                    color: AppColors.unSelectedText,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Hidden for Packages (no cleaning supplies).
class _DriverPaymentScreenCleaningSupplies extends ConsumerWidget {
  const _DriverPaymentScreenCleaningSupplies();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select(
        (state) => state.selectedServiceType,
      ),
    );
    if (selectedServiceType == ServiceType.packages.apiValue) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [32.verticalSpace, const AreCleaningSuppliesAvailable()],
    );
  }
}

class _DriverPaymentScreenFeesField extends ConsumerWidget {
  const _DriverPaymentScreenFeesField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final withCleaningSupplies = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.withCleaningSupplies,
      ),
    );
    final costAfterCleaningSupplies = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.costAfterCleaningSuplies,
      ),
    );
    final fees = ref.watch(
      driversPaymentControllerProvider.select((state) => state.fees),
    );
    if (!withCleaningSupplies || costAfterCleaningSupplies == null) {
      return const SizedBox.shrink();
    }
    return DriverPaymentScreenValueField(
      value: '${fees ?? costAfterCleaningSupplies}',
      labelText: DriverPaymentStrings.fees.tr(),
      onSubmitted: (value) => ref
          .read(driversPaymentControllerProvider.notifier)
          .editFeesAmount(double.tryParse(value)),
    );
  }
}
