import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/drop_down_textfield.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class PackagesDropdown extends StatelessWidget {
  final List<PackagesData> items;
  final PackagesData? selectedPackage;
  final Function(PackagesData) onSelected;

  const PackagesDropdown({
    super.key,
    required this.items,
    required this.selectedPackage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(AppStrings.packages),
          style: AppTextStyle.poppinsMedium16,
        ),
        8.verticalSpace,
        DropDownField(
          value: selectedPackage?.id,
          items: items.map((pkg) => pkg.id).toList(),
          onChanged: (value) {
            final selected = items.where((pkg) => pkg.id == value).firstOrNull;
            if (selected != null) onSelected(selected);
          },
        ),
      ],
    );
  }
}
