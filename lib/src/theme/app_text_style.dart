import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/manager/font_family.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// App text styles, named `<font><Weight><Size>` (e.g. [poppinsSemiBold18]).
///
/// Default color is [AppColors.blackText]; override it with `copyWith(color: ...)`.
/// Sizes are scaled with ScreenUtil (`.sp`).
abstract class AppTextStyle {
  static TextStyle _poppins(double size, FontWeight weight) => TextStyle(
    fontFamily: FontFamily.poppins,
    fontSize: size.sp,
    fontWeight: weight,
    color: AppColors.blackText,
  );

  static TextStyle _instrumentSans(double size, FontWeight weight) => TextStyle(
    fontFamily: FontFamily.instrumentSan,
    fontSize: size.sp,
    fontWeight: weight,
    color: AppColors.blackText,
  );

  // Poppins Regular
  static TextStyle get poppinsRegular10 => _poppins(10, FontWeight.w400);
  static TextStyle get poppinsRegular11 => _poppins(11, FontWeight.w400);
  static TextStyle get poppinsRegular12 => _poppins(12, FontWeight.w400);
  static TextStyle get poppinsRegular13 => _poppins(13, FontWeight.w400);
  static TextStyle get poppinsRegular14 => _poppins(14, FontWeight.w400);
  static TextStyle get poppinsRegular15 => _poppins(15, FontWeight.w400);
  static TextStyle get poppinsRegular16 => _poppins(16, FontWeight.w400);
  static TextStyle get poppinsRegular18 => _poppins(18, FontWeight.w400);
  static TextStyle get poppinsRegular20 => _poppins(20, FontWeight.w400);
  static TextStyle get poppinsRegular22 => _poppins(22, FontWeight.w400);
  static TextStyle get poppinsRegular24 => _poppins(24, FontWeight.w400);
  static TextStyle get poppinsRegular26 => _poppins(26, FontWeight.w400);
  static TextStyle get poppinsRegular28 => _poppins(28, FontWeight.w400);
  static TextStyle get poppinsRegular32 => _poppins(32, FontWeight.w400);

  // Poppins Medium
  static TextStyle get poppinsMedium10 => _poppins(10, FontWeight.w500);
  static TextStyle get poppinsMedium11 => _poppins(11, FontWeight.w500);
  static TextStyle get poppinsMedium12 => _poppins(12, FontWeight.w500);
  static TextStyle get poppinsMedium13 => _poppins(13, FontWeight.w500);
  static TextStyle get poppinsMedium14 => _poppins(14, FontWeight.w500);
  static TextStyle get poppinsMedium15 => _poppins(15, FontWeight.w500);
  static TextStyle get poppinsMedium16 => _poppins(16, FontWeight.w500);
  static TextStyle get poppinsMedium18 => _poppins(18, FontWeight.w500);
  static TextStyle get poppinsMedium20 => _poppins(20, FontWeight.w500);
  static TextStyle get poppinsMedium22 => _poppins(22, FontWeight.w500);
  static TextStyle get poppinsMedium24 => _poppins(24, FontWeight.w500);
  static TextStyle get poppinsMedium26 => _poppins(26, FontWeight.w500);
  static TextStyle get poppinsMedium28 => _poppins(28, FontWeight.w500);
  static TextStyle get poppinsMedium32 => _poppins(32, FontWeight.w500);

  // Poppins SemiBold
  static TextStyle get poppinsSemiBold10 => _poppins(10, FontWeight.w600);
  static TextStyle get poppinsSemiBold11 => _poppins(11, FontWeight.w600);
  static TextStyle get poppinsSemiBold12 => _poppins(12, FontWeight.w600);
  static TextStyle get poppinsSemiBold13 => _poppins(13, FontWeight.w600);
  static TextStyle get poppinsSemiBold14 => _poppins(14, FontWeight.w600);
  static TextStyle get poppinsSemiBold15 => _poppins(15, FontWeight.w600);
  static TextStyle get poppinsSemiBold16 => _poppins(16, FontWeight.w600);
  static TextStyle get poppinsSemiBold18 => _poppins(18, FontWeight.w600);
  static TextStyle get poppinsSemiBold20 => _poppins(20, FontWeight.w600);
  static TextStyle get poppinsSemiBold22 => _poppins(22, FontWeight.w600);
  static TextStyle get poppinsSemiBold24 => _poppins(24, FontWeight.w600);
  static TextStyle get poppinsSemiBold26 => _poppins(26, FontWeight.w600);
  static TextStyle get poppinsSemiBold28 => _poppins(28, FontWeight.w600);
  static TextStyle get poppinsSemiBold32 => _poppins(32, FontWeight.w600);

  // Poppins Bold
  static TextStyle get poppinsBold10 => _poppins(10, FontWeight.w700);
  static TextStyle get poppinsBold11 => _poppins(11, FontWeight.w700);
  static TextStyle get poppinsBold12 => _poppins(12, FontWeight.w700);
  static TextStyle get poppinsBold13 => _poppins(13, FontWeight.w700);
  static TextStyle get poppinsBold14 => _poppins(14, FontWeight.w700);
  static TextStyle get poppinsBold15 => _poppins(15, FontWeight.w700);
  static TextStyle get poppinsBold16 => _poppins(16, FontWeight.w700);
  static TextStyle get poppinsBold18 => _poppins(18, FontWeight.w700);
  static TextStyle get poppinsBold20 => _poppins(20, FontWeight.w700);
  static TextStyle get poppinsBold22 => _poppins(22, FontWeight.w700);
  static TextStyle get poppinsBold24 => _poppins(24, FontWeight.w700);
  static TextStyle get poppinsBold26 => _poppins(26, FontWeight.w700);
  static TextStyle get poppinsBold28 => _poppins(28, FontWeight.w700);
  static TextStyle get poppinsBold32 => _poppins(32, FontWeight.w700);

  // Poppins ExtraBold
  static TextStyle get poppinsExtraBold10 => _poppins(10, FontWeight.w800);
  static TextStyle get poppinsExtraBold11 => _poppins(11, FontWeight.w800);
  static TextStyle get poppinsExtraBold12 => _poppins(12, FontWeight.w800);
  static TextStyle get poppinsExtraBold13 => _poppins(13, FontWeight.w800);
  static TextStyle get poppinsExtraBold14 => _poppins(14, FontWeight.w800);
  static TextStyle get poppinsExtraBold15 => _poppins(15, FontWeight.w800);
  static TextStyle get poppinsExtraBold16 => _poppins(16, FontWeight.w800);
  static TextStyle get poppinsExtraBold18 => _poppins(18, FontWeight.w800);
  static TextStyle get poppinsExtraBold20 => _poppins(20, FontWeight.w800);
  static TextStyle get poppinsExtraBold22 => _poppins(22, FontWeight.w800);
  static TextStyle get poppinsExtraBold24 => _poppins(24, FontWeight.w800);
  static TextStyle get poppinsExtraBold26 => _poppins(26, FontWeight.w800);
  static TextStyle get poppinsExtraBold28 => _poppins(28, FontWeight.w800);
  static TextStyle get poppinsExtraBold32 => _poppins(32, FontWeight.w800);

  // InstrumentSans Regular
  static TextStyle get instrumentSansRegular12 =>
      _instrumentSans(12, FontWeight.w400);
  static TextStyle get instrumentSansRegular14 =>
      _instrumentSans(14, FontWeight.w400);
  static TextStyle get instrumentSansRegular16 =>
      _instrumentSans(16, FontWeight.w400);

  // InstrumentSans Medium
  static TextStyle get instrumentSansMedium12 =>
      _instrumentSans(12, FontWeight.w500);
  static TextStyle get instrumentSansMedium14 =>
      _instrumentSans(14, FontWeight.w500);
  static TextStyle get instrumentSansMedium16 =>
      _instrumentSans(16, FontWeight.w500);

  // InstrumentSans SemiBold
  static TextStyle get instrumentSansSemiBold12 =>
      _instrumentSans(12, FontWeight.w600);
  static TextStyle get instrumentSansSemiBold14 =>
      _instrumentSans(14, FontWeight.w600);
  static TextStyle get instrumentSansSemiBold16 =>
      _instrumentSans(16, FontWeight.w600);

  // InstrumentSans Bold
  static TextStyle get instrumentSansBold12 =>
      _instrumentSans(12, FontWeight.w700);
  static TextStyle get instrumentSansBold14 =>
      _instrumentSans(14, FontWeight.w700);
  static TextStyle get instrumentSansBold16 =>
      _instrumentSans(16, FontWeight.w700);
}
