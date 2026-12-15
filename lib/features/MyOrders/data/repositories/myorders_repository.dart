import 'package:hcs/features/MyOrders/data/datasources/my_orders_data_source.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'myorders_repository.g.dart';

@Riverpod(keepAlive: true)
MyOrdersRepository myOrdersRepository(Ref ref) {
  final networkService = ref.watch(networkServiceProvider);
  return MyOrdersRepository(MyOrdersDataSource(networkService));
}

/// Every method throws when the request fails, so a returned response always
/// has non-null `data`. HTTP errors surface as `ApiException`s, backend errors
/// (and unparsable bodies) as an [AppException] holding the server message.
class MyOrdersRepository {
  MyOrdersRepository(this._remoteDatasource);

  final MyOrdersDataSource _remoteDatasource;

  Future<ApiResponse<ServicesOrder>> getServicesOrders({
    required int page,
    String? status,
    String? orderSearched,
    String? dateType,
    String? date,
    String? shiftType,
  }) async {
    final response = await _remoteDatasource.getServicesOrders(
      page: page,
      status: status,
      orderSearched: orderSearched,
      date: date,
      dateType: dateType,
      shiftType: shiftType,
    );
    return _requireData(response);
  }

  Future<ApiResponse<OrderDetails>> getServicesOrderDetails({
    required String serviceOrderId,
  }) async {
    final response = await _remoteDatasource.getOderDetails(
      serviceOrderId: serviceOrderId,
    );
    return _requireData(response);
  }

  Future<ApiResponse<List>> orderCancelltion({
    required String serviceOrderId,
  }) async {
    final response = await _remoteDatasource.orderCancelltion(
      serviceOrderId: serviceOrderId,
    );
    return _requireData(response);
  }

  Future<AppointmentModel> getAppontments({
    required int page,
    required String orderId,
    String? dateType,
  }) {
    return _remoteDatasource.getAppointments(
      page: page,
      orderId: orderId,
      dateType: dateType,
    );
  }

  ApiResponse<T> _requireData<T>(ApiResponse<T> response) {
    if (response.data == null) throw AppException(response.message);
    return response;
  }
}
