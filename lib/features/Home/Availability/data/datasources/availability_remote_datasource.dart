import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class AvailabilityRemoteDatasource {
  AvailabilityRemoteDatasource(this._networkService);

  final NetworkService _networkService;

  Future<ApiResponse<List<PackagesData>>> getPackages() async {
    final response = await _networkService.get(ApiConstance.getPackages);
    return ApiResponse.fromJson(
      response.data as Map<String, dynamic>,
      (json) => (json as List)
          .map((e) => PackagesData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
