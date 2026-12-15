import 'package:hcs/features/MyOrders/data/repositories/myorders_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cancelling_order_controller.g.dart';

/// Cancels an order. `AsyncData(null)` means idle or cancelled.
@riverpod
class CancellingOrderController extends _$CancellingOrderController {
  @override
  FutureOr<void> build() {}

  Future<void> orderCancelltion({required String serviceOrderID}) async {
    final repo = ref.read(myOrdersRepositoryProvider);
    state = const AsyncLoading();
    try {
      await repo.orderCancelltion(serviceOrderId: serviceOrderID);
      if (!ref.mounted) return;
      state = const AsyncData(null);
    } catch (e, st) {
      if (!ref.mounted) return;
      state = AsyncError(e, st);
    }
  }
}
