import 'package:hcs/features/report/data/datasources/report_datasource.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'report_repository.g.dart';

@Riverpod(keepAlive: true)
ReportRepository reportRepository(Ref ref) {
  final networkServices = ref.watch(networkServiceProvider);
  return ReportRepository(ReportRemoteDatasource(networkServices));
}

class ReportRepository {
  final ReportRemoteDatasource _remoteDatasource;

  ReportRepository(this._remoteDatasource);

  static const String _fetchError = 'Failed to fetch Reports';

  /// Throws an [AppException] when the request failed, so a returned
  /// response always has `data`.
  Future<ApiResponse<OrdersReport>> getReport(int page) async {
    final result = await _remoteDatasource.getReport(page);
    if (result.hasFailed || result.data == null) {
      throw AppException(result.message ?? _fetchError);
    }
    return result;
  }
}
