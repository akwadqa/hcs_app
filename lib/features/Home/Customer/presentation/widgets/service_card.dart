import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class ServiceCard extends StatelessWidget {
  final ServiceType? serviceType;
  final bool enabled;

  const ServiceCard({super.key, this.serviceType, this.enabled = true});

  static const double _radius = 8;
  static const double _disabledOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    final type = serviceType;
    Widget card = Container(
      width: 342.w,
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radius),
        image: DecorationImage(
          image: AssetImage(Assets.images.dummycard.path),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: 342.w,
        height: 150.h,
        alignment: Alignment.bottomCenter,
        padding: EdgeInsets.only(
          top: 85.h,
          bottom: 15.h,
          left: 50.w,
          right: 50.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_radius),
          gradient: AppColors.serviceCardGradient,
        ),
        child: type != null
            ? Text(
                type.labelKey.tr(),
                textAlign: TextAlign.center,
                style: AppTextStyle.poppinsBold32.copyWith(
                  color: AppColors.white,
                ),
              )
            : const SizedBox.shrink(),
      ),
    );

    if (!enabled) {
      card = Opacity(
        opacity: _disabledOpacity,
        child: AbsorbPointer(child: card),
      );
    }

    return card;
  }
}
