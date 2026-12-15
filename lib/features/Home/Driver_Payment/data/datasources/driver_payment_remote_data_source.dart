import 'package:hcs/features/Home/Driver_Payment/data/models/customer_balance_model.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/drivers_model.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class DriverPaymentRemoteDataSource {
  DriverPaymentRemoteDataSource(this._networkService);

  static const int _successStatusCode = 200;

  final NetworkService _networkService;

  Future<Drivers> getDrivers({required int page}) async {
    final response = await _networkService.get(
      ApiConstance.getDrivers(page.toString()),
    );
    _ensureSucceeded(response, 'Failed to Get Drivers');
    return Drivers.fromJson(response.data);
  }

  Future<DiscountTypes> getDiscountType() async {
    final response = await _networkService.get(ApiConstance.getDiscoutType());
    _ensureSucceeded(response, 'Failed to Get DiscountTypes');
    return DiscountTypes.fromJson(response.data);
  }

  Future<CustomerBalanceModel> getCustomerBalance(String customerId) async {
    final response = await _networkService.get(
      ApiConstance.getCustomerBalance(customerId: customerId),
    );
    _ensureSucceeded(response, 'Failed to Get getDiscoutType');
    return CustomerBalanceModel.fromJson(response.data);
  }

  void _ensureSucceeded(dynamic response, String fallbackMessage) {
    if (response.statusCode != _successStatusCode) {
      throw Exception(response.statusMessage ?? fallbackMessage);
    }
  }
}
