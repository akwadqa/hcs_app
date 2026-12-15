import 'package:hcs/features/Home/Driver_Payment/data/datasources/driver_payment_remote_data_source.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/customer_balance_model.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/discount_type.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/drivers_model.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'driver_payment_repo.g.dart';

@Riverpod(keepAlive: true)
DriverPaymentRepository driverPaymentRepository(Ref ref) =>
    DriverPaymentRepository(
      DriverPaymentRemoteDataSource(ref.watch(networkServiceProvider)),
    );

class DriverPaymentRepository {
  DriverPaymentRepository(this._remoteDataSource);

  final DriverPaymentRemoteDataSource _remoteDataSource;

  Future<Drivers> getDrivers({required int page}) =>
      _remoteDataSource.getDrivers(page: page);

  Future<DiscountTypes> getDiscountType() =>
      _remoteDataSource.getDiscountType();

  Future<CustomerBalanceModel> getCustomerBalance(String customerId) =>
      _remoteDataSource.getCustomerBalance(customerId);
}
