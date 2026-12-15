import 'package:hcs/features/Home/Customer/data/datasources/customer_remote_datasource.dart';
import 'package:hcs/features/Home/Customer/data/models/add_cutomer_mdoel.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'customer_repository.g.dart';

@Riverpod(keepAlive: true)
CustomerRepository customerRepository(Ref ref) => CustomerRepository(
  CustomerRemoteDatasource(ref.watch(networkServiceProvider)),
);

class CustomerRepository {
  CustomerRepository(this._remoteDatasource);

  final CustomerRemoteDatasource _remoteDatasource;

  static const String _getCustomersError = 'Failed to Get Customers';

  Future<bool> addCustomer({required AddCustomerParams params}) async {
    await _remoteDatasource.addCustomer(params);
    return true;
  }

  Future<ApiResponse<List<Customers>>> getCustomers({
    required int page,
    required String customerName,
  }) async {
    final result = await _remoteDatasource.getCustomers(
      page: page,
      customerName: customerName,
    );
    if (!result.hasSucceeded) {
      throw AppException(result.message ?? _getCustomersError);
    }
    return result;
  }
}
