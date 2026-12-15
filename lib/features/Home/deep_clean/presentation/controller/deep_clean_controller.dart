import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/deep_clean/data/repo/deep_clean_repository.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/features/Home/deep_clean/presentation/controller/deep_clean_state.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deep_clean_controller.g.dart';

@riverpod
class DeepCleanController extends _$DeepCleanController {
  static const int _minQty = 1;

  int _latestServicesRequest = 0;

  @override
  DeepCleanState build() => const DeepCleanState();

  HomeServiceMode get mode {
    final selected = ref
        .read(availabilityControllerProvider)
        .selectedServiceType;
    return HomeServiceMode.fromSelectedServiceType(selected);
  }

  // --- Step 1 ---
  Future<void> fetchServices() async {
    final requestId = ++_latestServicesRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestServicesRequest;

    final repository = ref.read(deepCleanRepositoryProvider);
    final serviceType = mode.apiServiceType;
    state = state.copyWith(services: const AsyncLoading());
    try {
      final services = await repository.getServiceItems(
        serviceType: serviceType,
      );
      if (isOutdated()) return;
      state = state.copyWith(services: AsyncData(services));
    } catch (error, stackTrace) {
      if (isOutdated()) return;
      state = state.copyWith(services: AsyncError(error, stackTrace));
    }
  }

  /// Fetches the services only when none are loaded yet.
  Future<void> fetchServicesIfEmpty() async {
    if ((state.services.value ?? const []).isEmpty) await fetchServices();
  }

  void selectServiceType(DeepCleanServiceType type) =>
      state = state.copyWith(selectedServiceType: type);

  void selectShift(DeepCleanShift shift) =>
      state = state.copyWith(selectedShift: shift);

  void selectDate(DateTime date) => state = state.copyWith(selectedDate: date);

  // --- Step 2: cards ---
  void addServiceCard() => state = state.copyWith(
    selectedServices: [...state.selectedServices, null],
  );

  void removeServiceCard(int index) {
    final cards = state.selectedServices;
    if (cards.length <= 1 || index < 0 || index >= cards.length) return;
    final removed = cards[index];
    state = state.copyWith(
      selectedServices: [...cards]..removeAt(index),
      quantities: removed == null
          ? state.quantities
          : (Map.of(state.quantities)..remove(removed.itemCode)),
    );
  }

  void selectServiceAt(int index, ServiceItemModel? service) {
    if (index < 0 || index >= state.selectedServices.length) return;
    final cards = [...state.selectedServices];
    cards[index] = service;
    state = state.copyWith(selectedServices: cards);
  }

  /// Maintenance only: number of devices, at least 1.
  void setQty(String itemCode, int qty) {
    state = state.copyWith(
      quantities: {
        ...state.quantities,
        itemCode: qty < _minQty ? _minQty : qty,
      },
    );
  }

  /// Used by the order summary: removes a chosen service by its item code.
  void removeChosenService(String itemCode) {
    final cards = state.selectedServices
        .where((service) => service?.itemCode != itemCode)
        .toList();
    state = state.copyWith(
      selectedServices: cards.isEmpty ? [null] : cards,
      quantities: Map.of(state.quantities)..remove(itemCode),
    );
  }

  void reset() => state = DeepCleanState(mode: state.mode);
}
