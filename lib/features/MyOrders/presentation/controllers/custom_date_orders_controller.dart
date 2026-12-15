import 'package:hcs/features/MyOrders/data/repositories/myorders_repository.dart';
import 'package:hcs/features/MyOrders/domain/enums/orders_date_type.dart';
import 'package:hcs/features/MyOrders/domain/models/services_order/services_order_model.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/orders_list_state.dart';
import 'package:hcs/src/enums/orders_status_enums.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'custom_date_orders_controller.g.dart';

/// Paginated orders of the "Pick date" tab. Nothing is loaded until a date
/// is picked.
@riverpod
class CustomDateOrdersController extends _$CustomDateOrdersController {
  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const String _apiDateLocale = 'en';

  @override
  OrdersListState build() => const OrdersListState(orders: AsyncData([]));

  String? _selectedDate;
  List<Order> _orders = const [];
  int _currentPage = 1;
  int _totalPages = 1;
  int _latestOrdersRequest = 0;

  String _searchQuery = '';
  String _currentStatus = OrderStatus.all.apiValue;
  String? _currentShiftType;

  /// Loads the first page for [date] (a calendar day picked by the user).
  Future<List<Order>?> selectDate(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return fetchOrdersForDate(
      date: DateFormat(_apiDateFormat, _apiDateLocale).format(day),
    );
  }

  /// [date] is `yyyy-MM-dd`; `null` reuses the last picked date.
  Future<List<Order>?> fetchOrdersForDate({
    required String? date,
    int page = 1,
    bool showLoading = true,
  }) async {
    final selectedDate = date ?? _selectedDate;
    if (selectedDate == null) return null;
    _selectedDate = selectedDate;

    final requestId = ++_latestOrdersRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestOrdersRequest;
    final repo = ref.read(myOrdersRepositoryProvider);
    if (showLoading) state = state.copyWith(orders: const AsyncLoading());

    try {
      final response = await repo.getServicesOrders(
        page: page,
        date: selectedDate,
        dateType: OrdersDateType.custom.apiValue,
        status: _currentStatus == OrderStatus.all.apiValue
            ? null
            : _currentStatus,
        orderSearched: _searchQuery.isEmpty ? null : _searchQuery,
        shiftType: _currentShiftType,
      );
      if (isOutdated()) return null;

      _currentPage = response.pagination?.currentPage ?? 1;
      _totalPages = response.pagination?.totalPages ?? 1;

      final orders = response.data?.orders ?? const <Order>[];
      _orders = page == 1 ? orders : [..._orders, ...orders];
      state = state.copyWith(orders: AsyncData(_orders));
      return _orders;
    } catch (e, st) {
      if (isOutdated()) return null;
      state = state.copyWith(orders: AsyncError(e, st));
      return null;
    }
  }

  Future<bool> loadMore() async {
    if (_selectedDate == null) return false;
    if (_currentPage >= _totalPages) return false;

    final result = await fetchOrdersForDate(
      date: _selectedDate,
      page: _currentPage + 1,
      showLoading: false,
    );
    return result?.isNotEmpty ?? false;
  }

  Future<bool> refresh() async {
    final selectedDate = _selectedDate;
    if (selectedDate == null) return false;

    _orders = const [];
    _currentPage = 1;
    _totalPages = 1;

    await fetchOrdersForDate(date: selectedDate);
    return true;
  }

  void applySearch(String query) {
    _searchQuery = query;
    refresh();
  }

  void applyStatusFilter(String status) {
    _currentStatus = status;
    refresh();
  }

  void applyFilters({required String status, String? shiftType}) {
    _currentStatus = status;
    _currentShiftType = shiftType;
    refresh();
  }
}
