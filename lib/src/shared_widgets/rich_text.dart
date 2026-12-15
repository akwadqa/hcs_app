import 'package:flutter/material.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Label followed by a red `*` for required fields.
class StarredText extends StatelessWidget {
  const StarredText(this.text, {super.key, this.withStar = true});

  final String text;
  final bool withStar;

  static const String _star = ' *';

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text, style: AppTextStyle.poppinsMedium16),
          TextSpan(
            text: withStar ? _star : '',
            style: AppTextStyle.poppinsMedium16.copyWith(color: AppColors.red),
          ),
        ],
      ),
    );
  }
}
