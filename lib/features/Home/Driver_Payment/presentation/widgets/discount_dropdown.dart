import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/drop_down_textfield.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class DiscountDropdown extends StatelessWidget {
  final List<Discount> items;
  final Discount? selectedItem;
  final ValueChanged<Discount> onSelected;

  const DiscountDropdown({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.discountType.tr(), style: AppTextStyle.poppinsMedium16),
        8.verticalSpace,
        DropDownField(
          enabled: true,
          value: selectedItem?.title,
          items: items.map((discount) => discount.title).toList(),
          onChanged: (value) {
            final selected = items
                .where((discount) => discount.title == value)
                .firstOrNull;
            if (selected != null) onSelected(selected);
          },
        ),
      ],
    );
  }
}
