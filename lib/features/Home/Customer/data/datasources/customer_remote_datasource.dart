import 'package:dio/dio.dart';
import 'package:hcs/features/Home/Customer/data/models/add_cutomer_mdoel.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/network_service.dart';

class CustomerRemoteDatasource {
  CustomerRemoteDatasource(this._networkService);

  final NetworkService _networkService;

  static const int _successStatusCode = 200;
  static const String _addCustomerError = 'Failed to Add Customers';

  /// Succeeds when the HTTP status is 200 (the body is not checked).
  Future<void> addCustomer(AddCustomerParams params) async {
    final response = await _networkService.post(
      ApiConstance.addCustomers,
      data: FormData.fromMap(params.toFormMap()),
    );
    if (response.statusCode != _successStatusCode) {
      throw AppException(response.statusMessage ?? _addCustomerError);
    }
  }

  Future<ApiResponse<List<Customers>>> getCustomers({
    required int page,
    required String customerName,
  }) async {
    final response = await _networkService.get(
      ApiConstance.getCustomers(
        page: page.toString(),
        customerName: customerName,
      ),
    );
    return ApiResponse.fromJson(
      response.data as Map<String, dynamic>,
      (json) => (json as List)
          .map((e) => Customers.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
