import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';
import 'package:url_launcher/url_launcher.dart';

const _shadowOpacity = 0.04;

Future<void> launchExternalUri(Uri uri) async {
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    // Nothing to open the link with.
  }
}

/// A row that can be placed inside [DetailsCard].
abstract interface class DetailsCardRow implements Widget {
  bool get isVisible;
}

/// White rounded card that stacks its visible rows separated by dividers.
/// The card is not drawn at all when none of its rows are visible.
class DetailsCard extends StatelessWidget {
  final List<DetailsCardRow> rows;

  const DetailsCard({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    final visibleRows = rows.where((row) => row.isVisible).toList();
    if (visibleRows.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: _shadowOpacity),
            blurRadius: 8.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Column(
        children: [
          for (var i = 0; i < visibleRows.length; i++) ...[
            visibleRows[i],
            if (i < visibleRows.length - 1)
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.cardDividerGrey,
              ),
          ],
        ],
      ),
    );
  }
}

/// Icon + title + value row. Hidden when [value] is null or empty.
class DetailRow extends StatelessWidget implements DetailsCardRow {
  final IconData icon;
  final String title;
  final String? value;

  /// Shows the title above the value (used for the customer name).
  final bool stacked;

  /// Highlights the value in bold green (used for the total price).
  final bool isTotal;
  final Widget? trailing;
  final VoidCallback? onTap;

  const DetailRow({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.stacked = false,
    this.isTotal = false,
    this.trailing,
    this.onTap,
  });

  @override
  bool get isVisible => value?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    final trailing = this.trailing;
    if (value == null || !isVisible) return const SizedBox.shrink();

    final titleStyle = AppTextStyle.poppinsMedium14.copyWith(
      color: stacked ? AppColors.blueText : AppColors.cardTitleGrey,
    );
    final valueStyle = isTotal
        ? AppTextStyle.poppinsBold16.copyWith(color: AppColors.cardTotalGreen)
        : (stacked
                  ? AppTextStyle.poppinsSemiBold14
                  : AppTextStyle.poppinsMedium14)
              .copyWith(color: AppColors.cardValueDark);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            _RowIcon(icon),
            12.horizontalSpace,
            if (stacked)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: titleStyle),
                    4.verticalSpace,
                    Text(value, style: valueStyle),
                  ],
                ),
              )
            else ...[
              Text(title, style: titleStyle),
              10.horizontalSpace,
              Expanded(
                child: Text(value, textAlign: TextAlign.end, style: valueStyle),
              ),
            ],
            if (trailing != null) ...[10.horizontalSpace, trailing],
          ],
        ),
      ),
    );
  }
}

/// Collapsible row that lists [items] under its title, e.g. employee names.
class ExpandableDetailRow extends StatefulWidget implements DetailsCardRow {
  final IconData icon;
  final String title;
  final List<String>? items;

  const ExpandableDetailRow({
    super.key,
    required this.icon,
    required this.title,
    this.items,
  });

  @override
  bool get isVisible => items?.isNotEmpty ?? false;

  @override
  State<ExpandableDetailRow> createState() => _ExpandableDetailRowState();
}

class _ExpandableDetailRowState extends State<ExpandableDetailRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    if (items == null || items.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Row(
              children: [
                _RowIcon(widget.icon),
                12.horizontalSpace,
                Expanded(
                  child: Text(
                    '${widget.title} (${items.length})',
                    style: AppTextStyle.poppinsMedium14.copyWith(
                      color: AppColors.cardValueDark,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    size: 22.sp,
                    color: AppColors.cardTitleGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 200),
          crossFadeState: _expanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox(width: double.infinity),
          secondChild: Padding(
            padding: EdgeInsetsDirectional.only(start: 39.w, bottom: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in items)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Text(
                      item,
                      style: AppTextStyle.poppinsRegular13.copyWith(
                        color: AppColors.cardTitleGrey,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RowIcon extends StatelessWidget {
  final IconData icon;

  const _RowIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 27.w,
      height: 27.w,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.lightBlueBackground,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 14.sp, color: AppColors.blueTitle),
    );
  }
}
