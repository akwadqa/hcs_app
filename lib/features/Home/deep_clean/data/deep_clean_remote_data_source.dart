import 'package:hcs/features/Home/deep_clean/domain/models/deep_clean_order_params.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class DeepCleanRemoteDataSource {
  final NetworkService _networkService;

  DeepCleanRemoteDataSource(this._networkService);

  static const int _successStatusCode = 200;

  /// GET the service items of a service type (Deep Clean / Maintenance).
  Future<ApiResponse<List<ServiceItemModel>>> getServiceItems({
    required String serviceType,
  }) async {
    final response = await _networkService.get(
      ApiConstance.getServiceItems(serviceType: serviceType),
    );

    if (response.data == null || response.statusCode != _successStatusCode) {
      throw Exception('Request getServiceItems failed');
    }

    return ApiResponse<List<ServiceItemModel>>.fromJson(
      response.data,
      (json) => (json as List)
          .map((e) => ServiceItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// POST create a Deep Clean order. Not used by the app; on error it still
  /// returns a mock success (kept as is).
  Future<ApiResponse<void>> createOrder(DeepCleanOrderParams params) async {
    try {
      final response = await _networkService.post(
        ApiConstance.createDeepCleanOrder(),
        queryParameters: params.toJson(),
      );

      if (response.data == null || response.statusCode != _successStatusCode) {
        throw Exception('Request createDeepCleanOrder failed');
      }

      return ApiResponse<void>.fromJson(response.data, (_) {});
    } catch (_) {
      return ApiResponse<void>.success(message: 'mock order created');
    }
  }
}
