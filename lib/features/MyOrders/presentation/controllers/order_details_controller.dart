import 'package:hcs/features/MyOrders/data/repositories/myorders_repository.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/order_details_state.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_details_controller.g.dart';

@riverpod
class OrderDetailsController extends _$OrderDetailsController {
  @override
  OrderDetailsState build() => const OrderDetailsState();

  int _latestDetailsRequest = 0;

  Future<OrderDetails?> fetchOrdersDetails({
    required String serviceOrderID,
  }) async {
    final requestId = ++_latestDetailsRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestDetailsRequest;
    final repo = ref.read(myOrdersRepositoryProvider);
    state = state.copyWith(details: const AsyncLoading());

    try {
      final response = await repo.getServicesOrderDetails(
        serviceOrderId: serviceOrderID,
      );
      if (isOutdated()) return null;

      final details = response.data;
      if (details == null) throw AppException(response.message);
      state = state.copyWith(details: AsyncData(details));
      return details;
    } catch (e, st) {
      if (isOutdated()) return null;
      state = state.copyWith(details: AsyncError(e, st));
      return null;
    }
  }
}
