import 'package:hcs/features/Home/Submit_Service/data/models/submit_service_params.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class SubmitServiceRemoteDataSource {
  SubmitServiceRemoteDataSource(this._networkService);

  static const String _statusCodeKey = 'status_code';
  static const int _successStatusCode = 200;

  final NetworkService _networkService;

  /// Posts the order; succeeds only when the body's `status_code` is 200.
  Future<bool> submitService(SubmitServiceParams params) async {
    final response = await _networkService.post(
      ApiConstance.submitService(),
      data: params.toMap(),
    );
    final statusCode = response.data[_statusCodeKey] as int?;
    return statusCode == _successStatusCode;
  }
}
