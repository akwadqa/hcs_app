import 'package:hcs/features/MyOrders/data/repositories/myorders_repository.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/appointment_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'appointment_controller.g.dart';

/// Paginated staff appointment logs of one order.
@riverpod
class AppointmentController extends _$AppointmentController {
  @override
  AppointmentState build() => const AppointmentState();

  List<Appointment> _appointmentsList = const [];
  int _currentPage = 1;
  int _totalPages = 1;
  int _latestAppointmentsRequest = 0;

  Future<List<Appointment>?> fetchAppontments({
    bool showLoading = true,
    required int page,
    required String serviceOrderID,
  }) async {
    final requestId = ++_latestAppointmentsRequest;
    bool isOutdated() =>
        !ref.mounted || requestId != _latestAppointmentsRequest;
    final repo = ref.read(myOrdersRepositoryProvider);
    if (showLoading) {
      state = state.copyWith(appointments: const AsyncLoading());
    }

    try {
      final response = await repo.getAppontments(
        page: page,
        orderId: serviceOrderID,
      );
      if (isOutdated()) return null;

      _currentPage = response.pagination.page;
      _totalPages = response.pagination.totalPages;
      _appointmentsList = page == 1
          ? response.data
          : [..._appointmentsList, ...response.data];
      state = state.copyWith(appointments: AsyncData(_appointmentsList));
      return _appointmentsList;
    } catch (e, st) {
      if (isOutdated()) return null;
      state = state.copyWith(appointments: AsyncError(e, st));
      return null;
    }
  }

  Future<bool> onLoadMoreApprovedOrders(String serviceOrderID) async {
    if (_currentPage >= _totalPages) return false;

    final result = await fetchAppontments(
      showLoading: false,
      page: _currentPage + 1,
      serviceOrderID: serviceOrderID,
    );
    return result?.isNotEmpty ?? false;
  }
}
