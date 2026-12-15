import 'package:hcs/features/Home/Customer/data/models/add_cutomer_mdoel.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';
import 'package:hcs/features/Home/Customer/data/repositories/customer_repository.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'customer_controller.g.dart';

/// Customer list (search + pagination), selected customer and add customer.
///
/// Known behavior kept on purpose: loading, searching or paginating the list
/// clears [CustomerState.selectedCustomer], and selecting a customer clears
/// [CustomerState.currentCustomersPage] (no more pages are loaded after it).
@riverpod
class CustomerController extends _$CustomerController {
  static const int _firstPage = 1;

  int _latestCustomersRequest = 0;

  @override
  CustomerState build() => const CustomerState();

  Future<void> addCustomer(AddCustomerParams params) async {
    final repository = ref.read(customerRepositoryProvider);
    final requestId = ++_latestCustomersRequest;
    state = state.copyWith(
      customers: const AsyncLoading(),
      addCustomer: const AsyncLoading(),
      currentCustomersPage: null,
      selectedCustomer: null,
    );

    try {
      await repository.addCustomer(params: params);
      if (!ref.mounted) return;
      await fetchCostumers();
      if (!ref.mounted) return;
      state = state.copyWith(addCustomer: const AsyncData(null));
    } catch (e, st) {
      if (!ref.mounted) return;
      final isLatest = requestId == _latestCustomersRequest;
      state = state.copyWith(
        customers: isLatest ? AsyncError(e, st) : state.customers,
        addCustomer: AsyncError(e, st),
        currentCustomersPage: null,
        selectedCustomer: null,
      );
    }
  }

  void toggleCustomer(Customers? selectedCustomer) {
    final isSameCustomer =
        state.selectedCustomer?.customerId == selectedCustomer?.customerId;
    state = state.copyWith(
      selectedCustomer: isSameCustomer ? null : selectedCustomer,
      currentCustomersPage: null,
    );
  }

  void searchCustomer(String customerName) {
    state = state.copyWith(
      customerSearchedFor: customerName,
      currentCustomersPage: null,
      selectedCustomer: null,
    );
    fetchCostumers();
  }

  Future<void> fetchCostumers() async {
    final repository = ref.read(customerRepositoryProvider);
    final requestId = ++_latestCustomersRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestCustomersRequest;

    state = state.copyWith(
      customers: const AsyncLoading(),
      currentCustomersPage: null,
      selectedCustomer: null,
    );

    try {
      final response = await repository.getCustomers(
        page: _firstPage,
        customerName: state.customerSearchedFor,
      );
      if (isOutdated()) return;

      final totalPages = response.pagination?.totalPages ?? _firstPage;
      state = state.copyWith(
        customers: AsyncData(response.data ?? []),
        currentCustomersPage: totalPages > _firstPage ? _firstPage + 1 : null,
        selectedCustomer: null,
      );
    } catch (e, st) {
      if (isOutdated()) return;
      state = state.copyWith(
        customers: AsyncError(e, st),
        currentCustomersPage: null,
        selectedCustomer: null,
      );
    }
  }

  Future<void> onLoadMoreCostumers() async {
    final page = state.currentCustomersPage;
    if (page == null) return;

    final repository = ref.read(customerRepositoryProvider);
    final requestId = ++_latestCustomersRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestCustomersRequest;

    try {
      final response = await repository.getCustomers(
        page: page,
        customerName: state.customerSearchedFor,
      );
      if (isOutdated()) return;

      final pagination = response.pagination;
      final hasNextPage =
          pagination != null && pagination.totalPages > pagination.currentPage;
      state = state.copyWith(
        customers: AsyncData([
          ...?state.customers.value,
          ...?response.data,
        ]),
        currentCustomersPage: hasNextPage ? pagination.currentPage + 1 : null,
        selectedCustomer: null,
      );
    } catch (e, st) {
      if (isOutdated()) return;
      state = state.copyWith(
        customers: AsyncError(e, st),
        currentCustomersPage: null,
        selectedCustomer: null,
      );
    }
  }
}
