import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/features/report/presentation/controller/report_controller.dart';
import 'package:hcs/features/report/presentation/widgets/report_page/report_node_tile.dart';
import 'package:hcs/src/shared_widgets/app_pagination_widget.dart';

/// Paginated timeline of report orders with pull-to-refresh.
class ReportScreenOrdersList extends ConsumerWidget {
  const ReportScreenOrdersList({super.key, required this.reports});

  final List<ReportModel> reports;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppPaginationWidget(
      onLoading: (_) =>
          ref.read(reportControllerProvider.notifier).loadNextPage(),
      enablePullDown: true,
      onRefresh: () =>
          ref.read(reportControllerProvider.notifier).refreshOrders(),
      child: ListView.builder(
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final reportItem = reports[index];
          if (index == 0) return ReportNodeTile.first(reportItem);
          if (index == reports.length - 1) {
            return ReportNodeTile.last(reportItem);
          }
          return ReportNodeTile.middle(reportItem);
        },
      ),
    );
  }
}
