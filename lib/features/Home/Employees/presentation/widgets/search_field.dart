import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/filter_status_menu.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// A reusable search input styled like the app's TextFormField theme.
/// When [tabIndex] is set, a filter button opens the orders filter menu.
class SearchField extends ConsumerWidget {
  final TextEditingController? controller;

  /// Defaults to the translated [AppStrings.search].
  final String? hintText;
  final VoidCallback? onClear;
  final ValueChanged<String>? onChanged;
  final Function(String)? onFieldSubmitted;
  final int? tabIndex;

  const SearchField({
    super.key,
    this.controller,
    this.hintText,
    this.onClear,
    this.onChanged,
    this.onFieldSubmitted,
    this.tabIndex,
  });

  static const double _iconSize = 16;
  static const double _filterIconSize = 33;
  static const double _filterIconPadding = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterTabIndex = tabIndex;
    return TextFormField(
      controller: controller,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        hintText: hintText ?? AppStrings.search.tr(),
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        prefixIcon: Assets.images.search.svg(
          width: _iconSize,
          height: _iconSize,
          fit: BoxFit.scaleDown,
        ),
        suffixIcon: filterTabIndex != null
            ? GestureDetector(
                onTap: () => showOrderFilterMenu(context, ref, filterTabIndex),
                child: const Icon(
                  Icons.filter_alt_rounded,
                  color: AppColors.primary,
                  size: _filterIconSize,
                ),
              ).onlyPadding(end: _filterIconPadding)
            : null,
      ),
    );
  }
}
