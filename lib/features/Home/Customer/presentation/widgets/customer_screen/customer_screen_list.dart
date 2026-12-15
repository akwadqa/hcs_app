import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/utils/customer_strings.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/custoemr_bar_chip.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Loaded customers with a "no more" / loading footer.
class CustomerScreenList extends ConsumerWidget {
  const CustomerScreenList({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customers =
        ref.watch(customerControllerProvider.select((s) => s.customers.value)) ??
        [];
    final hasNextPage = ref.watch(
      customerControllerProvider.select((s) => s.currentCustomersPage != null),
    );
    final selectedCustomerId = ref.watch(
      customerControllerProvider.select((s) => s.selectedCustomer?.customerId),
    );

    if (customers.isEmpty) return Assets.images.noDataMin.image();

    return ListView.separated(
      controller: scrollController,
      itemCount: customers.length + 1,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        if (index == customers.length) {
          return Center(
            child: hasNextPage
                ? const FadeCircleLoadingIndicator()
                : Text(
                    CustomerStrings.noMoreCustomers.tr(),
                    style: AppTextStyle.poppinsRegular16.copyWith(
                      color: AppColors.unSelectedText,
                    ),
                  ),
          );
        }
        final customer = customers[index];
        return CustomerBarChip(
          customer: customer,
          isEnabled: selectedCustomerId == customer.customerId,
        );
      },
      separatorBuilder: (_, _) => 16.verticalSpace,
    );
  }
}
