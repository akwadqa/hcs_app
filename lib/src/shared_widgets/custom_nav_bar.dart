import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({
    super.key,
    required this.onTap,
    required this.currentIndex,
  });

  final void Function(int) onTap;
  final int currentIndex;

  static const List<String> _titles = [
    AppStrings.home,
    AppStrings.myOrders,
    AppStrings.settings,
  ];
  static const double _unselectedAlpha = 0.5;

  @override
  Widget build(BuildContext context) {
    final icons = [
      Assets.images.homeSelected.path,
      Assets.images.myordersSelected.path,
      Assets.images.settingsSelected.path,
    ];
    return SafeArea(
      child: Container(
        padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
        height: 85.h,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Row(
          children: List.generate(_titles.length, (index) {
            final color = currentIndex == index
                ? AppColors.blueText
                : AppColors.blueText.withValues(alpha: _unselectedAlpha);
            return Expanded(
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        icons[index],
                        height: 24.h,
                        width: 24.h,
                        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                      ),
                      5.verticalSpace,
                      Text(
                        _titles[index].tr(),
                        style: AppTextStyle.poppinsRegular12.copyWith(
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
