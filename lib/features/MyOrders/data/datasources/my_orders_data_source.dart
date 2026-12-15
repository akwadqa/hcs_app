import 'package:dio/dio.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/network_service.dart';

/// Remote calls of the My Orders feature.
///
/// HTTP errors are thrown by the network interceptor as `ApiException`s.
/// Backend errors inside a 200 body are returned as a failed [ApiResponse]
/// (`data == null`); the repository turns them into exceptions.
class MyOrdersDataSource {
  MyOrdersDataSource(this._networkService);

  final NetworkService _networkService;

  static const int _pageSize = 10;
  static const int _successStatusCode = 200;
  static const String _supervisorAction = 'supervisor';

  static const String _pageKey = 'page';
  static const String _limitKey = 'limit';
  static const String _statusKey = 'status';
  static const String _searchKey = 'search';
  static const String _forDateKey = 'for_date';
  static const String _dateTypeKey = 'date_type';
  static const String _shiftTypeKey = 'shift_type';
  static const String _actionKey = 'action';
  static const String _serviceOrderIdKey = 'service_order_id';
  static const String _orderIdKey = 'order_id';

  Future<ApiResponse<ServicesOrder>> getServicesOrders({
    required int page,
    String? status,
    String? orderSearched,
    String? dateType,
    String? shiftType,
    String? date,
  }) async {
    final response = await _networkService.get(
      ApiConstance.myServicesOrders(),
      queryParameters: {
        _pageKey: page,
        _limitKey: _pageSize,
        if (status != null) _statusKey: status,
        if (orderSearched != null) _searchKey: orderSearched,
        if (date != null) _forDateKey: date,
        if (dateType != null) _dateTypeKey: dateType,
        if (shiftType != null) _shiftTypeKey: shiftType,
        _actionKey: _supervisorAction,
      },
    );
    return ApiResponse.fromJson(
      response.data,
      (json) => ServicesOrder.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<OrderDetails>> getOderDetails({
    required String serviceOrderId,
  }) async {
    final response = await _networkService.get(
      ApiConstance.getServiceOrderDetails(),
      queryParameters: {_serviceOrderIdKey: serviceOrderId},
    );
    return ApiResponse.fromJson(
      response.data,
      (json) => OrderDetails.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<List>> orderCancelltion({
    required String serviceOrderId,
  }) async {
    final response = await _networkService.post(
      ApiConstance.orderCancelltion(),
      data: FormData.fromMap({_serviceOrderIdKey: serviceOrderId}),
    );
    return ApiResponse.fromJson(response.data, (_) => []);
  }

  Future<AppointmentModel> getAppointments({
    required int page,
    required String orderId,
    String? dateType,
  }) async {
    final response = await _networkService.get(
      ApiConstance.appontmentsLogs(),
      queryParameters: {_pageKey: page, _dateTypeKey: dateType},
      data: FormData.fromMap({_orderIdKey: orderId}),
    );
    if (response.statusCode != _successStatusCode) {
      throw AppException(response.statusMessage);
    }
    return AppointmentModel.fromJson(response.data);
  }
}
