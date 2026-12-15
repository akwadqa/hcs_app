import 'package:hcs/features/MyOrders/data/repositories/myorders_repository.dart';
import 'package:hcs/features/MyOrders/domain/enums/orders_date_type.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/orders_list_state.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tomorrow_orders_controller.g.dart';

/// Paginated orders of the "Tomorrow" tab, filtered on the server.
@riverpod
class TomorrowOrdersController extends _$TomorrowOrdersController {
  @override
  OrdersListState build() => const OrdersListState();

  List<Order> _tomorrowList = const [];
  int _currentPage = 1;
  int _totalPages = 1;
  int _latestOrdersRequest = 0;

  String _searchQuery = '';
  String _currentStatus = OrderStatus.all.apiValue;
  String? _currentShiftType;

  Future<List<Order>?> fetchTomorrowOrders({
    bool showLoading = true,
    required int page,
  }) async {
    final requestId = ++_latestOrdersRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestOrdersRequest;
    final repo = ref.read(myOrdersRepositoryProvider);
    if (showLoading) state = state.copyWith(orders: const AsyncLoading());

    try {
      final response = await repo.getServicesOrders(
        page: page,
        dateType: OrdersDateType.tomorrow.apiValue,
        orderSearched: _searchQuery.isEmpty ? null : _searchQuery,
        status: _currentStatus == OrderStatus.all.apiValue
            ? null
            : _currentStatus,
        shiftType: _currentShiftType,
      );
      if (isOutdated()) return null;

      _currentPage = response.pagination?.currentPage ?? _currentPage;
      _totalPages = response.pagination?.totalPages ?? _totalPages;

      final orders = response.data?.orders;
      if (orders == null) throw AppException();

      _tomorrowList = page == 1 ? orders : [..._tomorrowList, ...orders];
      state = state.copyWith(orders: AsyncData(_tomorrowList));
      return _tomorrowList;
    } catch (e, st) {
      if (isOutdated()) return null;
      state = state.copyWith(orders: AsyncError(e, st));
      return null;
    }
  }

  Future<bool> onLoadMoreTomorrowOrders() async {
    if (_currentPage >= _totalPages) return false;

    final result = await fetchTomorrowOrders(
      showLoading: false,
      page: _currentPage + 1,
    );
    return result?.isNotEmpty ?? false;
  }

  Future<bool> refreshTomorrow() async {
    _tomorrowList = const [];
    _currentPage = 1;
    _totalPages = 1;

    await fetchTomorrowOrders(page: 1);
    return true;
  }

  void applySearch(String query) {
    _searchQuery = query;
    refreshTomorrow();
  }

  void applyStatusFilter(String status) {
    _currentStatus = status;
    refreshTomorrow();
  }

  void applyFilters({required String status, String? shiftType}) {
    _currentStatus = status;
    _currentShiftType = shiftType;
    refreshTomorrow();
  }
}
