import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/features/report/presentation/controller/report_controller.dart';
import 'package:hcs/features/report/presentation/utils/report_strings.dart';
import 'package:hcs/features/report/presentation/widgets/report_page/report_page_header.dart';
import 'package:hcs/features/report/presentation/widgets/report_page/report_screen_orders_list.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class ReportScreen extends ConsumerWidget {
  const ReportScreen({super.key});

  static const int _firstPage = 1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportState = ref.watch(reportControllerProvider);

    void retry() =>
        ref.read(reportControllerProvider.notifier).getReport(page: _firstPage);

    return Scaffold(
      appBar: CustomAppbar(
        title: context.tr(AppStrings.reports),
        hasBackArrow: true,
      ),
      body: reportState.when(
        loading: () => const Center(child: FadeCircleLoadingIndicator()),
        data: (report) => report == null
            ? AppErrorWidget(onTap: retry)
            : _ReportScreenBody(report: report),
        error: (_, _) => AppErrorWidget(onTap: retry),
      ),
    );
  }
}

class _ReportScreenBody extends StatelessWidget {
  const _ReportScreenBody({required this.report});

  final OrdersReport report;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportPageHeader(report: report),
        Divider(height: 0, color: AppColors.lightGray, thickness: 1.h),
        Text(
          context.tr(ReportStrings.recentTransactions),
          style: AppTextStyle.poppinsRegular16,
        ).onlyPadding(start: 8.w, top: 14.h, bottom: 20.h),
        Expanded(child: ReportScreenOrdersList(reports: report.reports)),
      ],
    );
  }
}
