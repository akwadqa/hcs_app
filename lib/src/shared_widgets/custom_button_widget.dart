import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Outlined or filled button showing the translated [text] key.
class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    required this.text,
    required this.onTap,
    required this.isFiled,
    required this.height,
    required this.width,
    this.boxDecoration,
    this.backgroundColor,
    this.color,
    this.content,
    this.radius,
    this.topPading,
  });

  final String text;
  final Widget? content;
  final Color? backgroundColor;
  final Color? color;
  final VoidCallback? onTap;
  final BoxDecoration? boxDecoration;
  final bool isFiled;
  final double height;
  final double width;
  final double? radius;
  final double? topPading;

  static const double _defaultRadius = 10;
  static const double _fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: boxDecoration,
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: backgroundColor ?? AppColors.transparent,
          foregroundColor: AppColors.black900,
          fixedSize: Size(width, height),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: color ?? backgroundColor ?? AppColors.transparent,
            ),
            borderRadius: BorderRadius.circular(radius ?? _defaultRadius),
          ),
        ),
        onPressed: onTap,
        child:
            content ??
            Text(
              context.tr(text),
              style: AppTextStyle.poppinsMedium16.copyWith(
                fontSize: _fontSize,
                color: isFiled ? AppColors.white : AppColors.black,
              ),
            ).centered(),
      ).onlyPadding(top: topPading ?? 0),
    );
  }
}
