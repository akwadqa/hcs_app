import 'package:hcs/features/report/data/repository/report_repository.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'report_controller.g.dart';

@riverpod
class ReportController extends _$ReportController {
  static const int _firstPage = 1;

  int _latestReportRequest = 0;
  List<ReportModel> _reports = const [];
  int _currentPage = _firstPage;
  int _totalPages = _firstPage;

  @override
  Future<OrdersReport?> build() async {
    final repository = ref.watch(reportRepositoryProvider);
    _resetPaging();
    ++_latestReportRequest;
    final response = await repository.getReport(_firstPage);
    return _mergePage(response, page: _firstPage);
  }

  Future<OrdersReport?> getReport({
    bool showLoading = true,
    required int page,
  }) async {
    final repository = ref.read(reportRepositoryProvider);
    final requestId = ++_latestReportRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestReportRequest;

    if (showLoading) state = const AsyncLoading();
    try {
      final response = await repository.getReport(page);
      if (isOutdated()) return null;
      final report = _mergePage(response, page: page);
      state = AsyncData(report);
      return report;
    } catch (e, st) {
      if (isOutdated()) return null;
      state = AsyncError(e, st);
      return null;
    }
  }

  Future<bool> loadNextPage() async {
    if (_currentPage >= _totalPages) return false;
    final result = await getReport(showLoading: false, page: _currentPage + 1);
    return result?.reports.isNotEmpty ?? false;
  }

  Future<bool> refreshOrders() async {
    _resetPaging();
    await getReport(page: _firstPage);
    return ref.mounted;
  }

  void _resetPaging() {
    _reports = const [];
    _currentPage = _firstPage;
    _totalPages = _firstPage;
  }

  /// Updates the paging fields and returns all loaded orders so far.
  OrdersReport _mergePage(
    ApiResponse<OrdersReport> response, {
    required int page,
  }) {
    final data = response.data;
    if (data == null) throw AppException(response.message);
    _currentPage = response.pagination?.currentPage ?? _currentPage;
    _totalPages = response.pagination?.totalPages ?? _totalPages;
    _reports = page == _firstPage
        ? data.reports
        : [..._reports, ...data.reports];
    return OrdersReport(reports: _reports, total: data.total);
  }
}
