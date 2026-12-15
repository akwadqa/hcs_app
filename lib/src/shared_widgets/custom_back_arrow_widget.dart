import 'package:flutter/material.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// Back arrow that pops the current route when there is one.
class CustomBackArrowWidget extends StatelessWidget {
  const CustomBackArrowWidget({super.key, this.color});

  final Color? color;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final navigator = Navigator.of(context);
        if (navigator.canPop()) navigator.pop();
      },
      child: Icon(
        Icons.arrow_back_ios_new_rounded,
        color: color ?? AppColors.backArrow,
        size: _iconSize,
      ),
    );
  }
}
