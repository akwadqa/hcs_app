import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/myorders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/enums/shift_type_enum.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Status + shift filter panel shown by `showOrderFilterMenu`.
class MyOrdersFilterPanel extends ConsumerWidget {
  const MyOrdersFilterPanel({super.key, required this.tabIndex});

  final int tabIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(myOrdersControllerProvider);
    final controller = ref.read(myOrdersControllerProvider.notifier);

    return Material(
      borderRadius: BorderRadius.circular(16),
      elevation: 12,
      color: AppColors.white,
      child: Container(
        width: 260,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(MyOrdersStrings.filterStatus.tr()),
            const SizedBox(height: 8),
            RadioGroup<OrderStatus>(
              groupValue: filter.status,
              onChanged: controller.updateStatus,
              child: Column(
                children: [
                  for (final status in OrderStatus.values)
                    _RadioItem<OrderStatus>(
                      title: status.labelKey.tr(),
                      value: status,
                      onSelected: controller.updateStatus,
                    ),
                ],
              ),
            ),
            const Divider(height: 24),
            _SectionTitle(AppStrings.shiftType.tr()),
            const SizedBox(height: 8),
            RadioGroup<ShiftTypeEnum>(
              groupValue: filter.shiftType,
              onChanged: controller.updateShiftType,
              child: Column(
                children: [
                  for (final shift in ShiftTypeEnum.values)
                    _RadioItem<ShiftTypeEnum>(
                      title: shift.labelKey.tr(),
                      value: shift,
                      onSelected: controller.updateShiftType,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: controller.clearFilters,
                    child: Text(MyOrdersStrings.clear.tr()),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CustomButton(
                    title: MyOrdersStrings.apply.tr(),
                    onPressed: () {
                      controller.applyFilters(tabIndex: tabIndex);
                      Navigator.pop(context);
                    },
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppTextStyle.poppinsBold14);
  }
}

class _RadioItem<T> extends StatelessWidget {
  const _RadioItem({
    required this.title,
    required this.value,
    required this.onSelected,
  });

  final String title;
  final T value;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onSelected(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Radio<T>(value: value),
            Expanded(child: Text(title, style: AppTextStyle.poppinsMedium14)),
          ],
        ),
      ),
    );
  }
}
