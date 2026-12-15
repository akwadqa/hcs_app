import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/customer_balance_model.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_divider.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_value_field.dart';
import 'package:hcs/src/shared_widgets/row_error_widget.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Customer outstanding / advance balances and the "use advance" toggle.
class DriverPaymentScreenBalanceSection extends ConsumerWidget {
  const DriverPaymentScreenBalanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerBalance = ref.watch(
      driversPaymentControllerProvider.select((state) => state.customerBalance),
    );

    return switch (customerBalance) {
      AsyncData(:final value) => _DriverPaymentScreenBalances(balance: value),
      AsyncLoading() => const LinearProgressIndicator(
        backgroundColor: AppColors.disabledButtonBackground,
        color: AppColors.primary,
      ),
      AsyncError() => SimpleErrorWidget(
        onTap: ref
            .read(driversPaymentControllerProvider.notifier)
            .getCustomerBalance,
      ),
    };
  }
}

class _DriverPaymentScreenBalances extends ConsumerWidget {
  const _DriverPaymentScreenBalances({required this.balance});

  /// Advance balance shown once it is used for this order.
  static const String _usedAdvanceBalance = '0';

  final CustomerBalanceData balance;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdvancedBalance = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.isAdvancedBalance,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DriverPaymentScreenDivider(),
        16.verticalSpace,
        Text(
          DriverPaymentStrings.outstandingBalance.tr(),
          style: AppTextStyle.poppinsMedium16,
        ),
        8.verticalSpace,
        DriverPaymentScreenValueField(
          value: '${balance.outstandingBalance}',
          readOnly: true,
        ),
        20.verticalSpace,
        Text(
          DriverPaymentStrings.advanceBalanceAmount.tr(),
          style: AppTextStyle.poppinsMedium16,
        ),
        12.verticalSpace,
        Row(
          children: [
            Flexible(
              child: DriverPaymentScreenValueField(
                value: isAdvancedBalance
                    ? _usedAdvanceBalance
                    : '${balance.advanceBalance}',
                readOnly: true,
              ),
            ),
            Checkbox(
              value: isAdvancedBalance,
              onChanged: (_) => ref
                  .read(driversPaymentControllerProvider.notifier)
                  .idAdvancedToggle(),
            ),
          ],
        ),
        20.verticalSpace,
        if (isAdvancedBalance) ...[
          Text(
            DriverPaymentStrings.usedAdvanceAmount.tr(),
            style: AppTextStyle.poppinsMedium16,
          ),
          8.verticalSpace,
          DriverPaymentScreenValueField(
            value: '${balance.advanceBalance}',
            readOnly: true,
          ),
        ],
        32.verticalSpace,
      ],
    );
  }
}
