import 'package:flutter/material.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// Thin divider between the payment screen sections.
class DriverPaymentScreenDivider extends StatelessWidget {
  const DriverPaymentScreenDivider({super.key});

  static const double _height = 0.1;

  @override
  Widget build(BuildContext context) {
    return const Divider(height: _height, color: AppColors.dividerGrey);
  }
}
