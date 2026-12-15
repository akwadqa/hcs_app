import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Full-screen error state. Tapping it calls [onTap] (usually a retry).
class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget({super.key, this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.error404Min.image(width: 300.w, height: 350.h),
            20.verticalSpace,
            Text(
              context.tr(AppStrings.pressToRefreash),
              style: AppTextStyle.poppinsRegular22.copyWith(
                color: AppColors.unSelectedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
