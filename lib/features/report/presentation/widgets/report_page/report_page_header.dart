import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/features/report/presentation/widgets/report_page/report_page_header_item.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// Net, received and outstanding totals of the report.
class ReportPageHeader extends StatelessWidget {
  const ReportPageHeader({super.key, required this.report});

  final OrdersReport report;

  @override
  Widget build(BuildContext context) {
    final totals = report.total;
    String amount(int value) => '$value ${context.tr(AppStrings.qr)} ';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ReportPageHeaderItem(
          title: context.tr(AppStrings.totalAmount),
          value: amount(totals.totalNetAmount),
        ),
        const _ReportPageHeaderDivider(),
        ReportPageHeaderItem(
          title: context.tr(AppStrings.totalPaidAmount),
          value: amount(totals.totalReceivedAmount),
        ),
        const _ReportPageHeaderDivider(),
        ReportPageHeaderItem(
          title: context.tr(AppStrings.outstandingAmount),
          value: amount(totals.totalOutstandingAmount),
        ),
      ],
    );
  }
}

class _ReportPageHeaderDivider extends StatelessWidget {
  const _ReportPageHeaderDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1.w, height: 70.h, color: AppColors.dividerGrey);
  }
}
