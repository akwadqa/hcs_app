import 'package:flutter/material.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Tappable settings row with an optional divider below it.
class SettingsScreenMenuItem extends StatelessWidget {
  const SettingsScreenMenuItem({
    super.key,
    required this.title,
    required this.onTap,
    this.showDivider = true,
  });

  final String title;
  final VoidCallback onTap;
  final bool showDivider;

  static const double _horizontalPadding = 12;
  static const double _verticalPadding = 8;
  static const double _trailingIconSize = 18;
  static const double _dividerHeight = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: _horizontalPadding,
            vertical: _verticalPadding,
          ),
          leading: const Icon(Icons.settings, color: AppColors.primary),
          title: Text(
            title,
            style: AppTextStyle.poppinsMedium16.copyWith(
              color: AppColors.black900,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: _trailingIconSize,
            color: AppColors.materialGrey,
          ),
          onTap: onTap,
        ),
        if (showDivider)
          const Divider(
            height: _dividerHeight,
            indent: _horizontalPadding,
            endIndent: _horizontalPadding,
            color: AppColors.lightGray,
          ),
      ],
    );
  }
}
