import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/src/enums/service_type.dart';

part 'deep_clean_state.freezed.dart';

enum DeepCleanShift {
  morning('Morning', DeepCleanStrings.shiftMorning, ShiftType.morning),
  evening('Evening', DeepCleanStrings.shiftEvening, ShiftType.evening);

  const DeepCleanShift(this.label, this.labelKey, this.shiftType);

  final String label;

  /// Translation key shown on the shift chip.
  final String labelKey;

  /// Shift sent to the backend.
  final ShiftType shiftType;
}

enum DeepCleanServiceType {
  onCall('On Call'),
  scheduled('Scheduled');

  final String label;
  const DeepCleanServiceType(this.label);
}

@freezed
abstract class DeepCleanState with _$DeepCleanState {
  const DeepCleanState._();

  const factory DeepCleanState({
    @Default(HomeServiceMode.deepClean) HomeServiceMode mode,

    // Step 1: services from the backend and selections.
    @Default(AsyncLoading()) AsyncValue<List<ServiceItemModel>> services,
    DeepCleanServiceType? selectedServiceType,
    @Default(DeepCleanShift.morning) DeepCleanShift? selectedShift,
    DateTime? selectedDate,

    // Step 2: service cards. `null` = empty card.
    @Default([null]) List<ServiceItemModel?> selectedServices,
    @Default({}) Map<String, int> quantities,
  }) = _DeepCleanState;

  bool get isFirstStepValid => selectedShift != null && selectedDate != null;

  /// Next is enabled only if at least one card has a selection.
  bool get canGoToSummary => selectedServices.any((s) => s != null);

  List<ServiceItemModel> get chosenServices =>
      selectedServices.whereType<ServiceItemModel>().toList();

  int qtyFor(String itemCode) => quantities[itemCode] ?? 1;

  double get subtotal => chosenServices.fold(
    0.0,
    (sum, s) => sum + ((s.rate ?? 0) * qtyFor(s.itemCode)),
  );
}
