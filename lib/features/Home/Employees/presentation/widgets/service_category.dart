import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Employees/presentation/controllers/employees_controller.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Service category chips.
///
/// The highlighted chip is local UI state: "on Call" and "Flexible" both send
/// `Flexible`. [selectedChip] is matched against the category values (the
/// first chip is used when it does not match), and OverTime forces Company.
class ServiceCategoryChips extends ConsumerStatefulWidget {
  final String selectedChip;
  const ServiceCategoryChips({super.key, required this.selectedChip});

  @override
  ServiceCategoryChipsState createState() => ServiceCategoryChipsState();
}

class ServiceCategoryChipsState extends ConsumerState<ServiceCategoryChips> {
  static const List<ServiceCategory> _categories = [
    ServiceCategory.onCall,
    ServiceCategory.stayIn,
    ServiceCategory.company,
    ServiceCategory.flexible,
  ];
  static const int _columns = 2;

  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    final index = _categories.indexWhere(
      (c) => c.apiValue == widget.selectedChip,
    );
    _selectedIndex = index == -1 ? 0 : index;
    Future.microtask(() {
      if (mounted) _sendCategory(_selectedIndex);
    });
  }

  /// "on Call" is sent as `Flexible`.
  void _sendCategory(int index) {
    final category = _categories[index] == ServiceCategory.onCall
        ? ServiceCategory.flexible
        : _categories[index];
    ref
        .read(employeesControllerProvider.notifier)
        .selectServiceCategory(category.apiValue);
  }

  void _onTap(int index) {
    setState(() => _selectedIndex = index);
    _sendCategory(index);
  }

  @override
  Widget build(BuildContext context) {
    final isOvertime = ref.watch(
      availabilityControllerProvider.select(
        (s) => s.selectedShiftType == ShiftType.overTime.apiValue,
      ),
    );
    final companyIndex = _categories.indexOf(ServiceCategory.company);
    if (isOvertime && _selectedIndex != companyIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() => _selectedIndex = companyIndex);
        ref
            .read(employeesControllerProvider.notifier)
            .selectServiceCategory(ServiceCategory.company.apiValue);
      });
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _columns,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 100.w / 30.h,
      ),
      itemCount: _categories.length,
      itemBuilder: (context, index) => _ServiceCategoryChip(
        label: _categories[index].labelKey.tr(),
        isSelected: index == _selectedIndex,
        onTap: isOvertime ? null : () => _onTap(index),
      ),
    );
  }
}

class _ServiceCategoryChip extends StatelessWidget {
  const _ServiceCategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 345.w,
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: isSelected ? AppColors.white : AppColors.unSelectedGrey,
          border: Border.all(
            style: isSelected ? BorderStyle.solid : BorderStyle.none,
            color: AppColors.primary,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyle.poppinsMedium16.copyWith(
            color: isSelected ? AppColors.blackText : AppColors.unSelectedText,
          ),
        ),
      ),
    );
  }
}
