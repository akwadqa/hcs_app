import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class ReportRemoteDatasource {
  final NetworkService _networkService;

  ReportRemoteDatasource(this._networkService);

  static const String _actionKey = 'action';
  static const String _supervisorAction = 'supervisor';
  static const String _pageKey = 'page';

  Future<ApiResponse<OrdersReport>> getReport(int page) async {
    try {
      final response = await _networkService.get(
        ApiConstance.getReport,
        queryParameters: {_actionKey: _supervisorAction, _pageKey: page},
      );
      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => OrdersReport.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      return ApiResponse.error(message: e.toString());
    }
  }
}
