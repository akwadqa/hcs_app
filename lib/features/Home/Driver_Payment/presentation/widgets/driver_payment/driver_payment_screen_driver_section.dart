import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/paginated_dropdown_drivers.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/shared_widgets/row_error_widget.dart';

/// Driver dropdown, or its loading / error state.
class DriverPaymentScreenDriverSection extends ConsumerWidget {
  const DriverPaymentScreenDriverSection({
    super.key,
    required this.dropdownKey,
  });

  final GlobalKey<PaginatedDriverDropdownState> dropdownKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drivers = ref.watch(
      driversPaymentControllerProvider.select((state) => state.drivers),
    );

    return switch (drivers) {
      AsyncData() => PaginatedDriverDropdown(key: dropdownKey),
      AsyncLoading() => const FadeCircleLoadingIndicator(),
      AsyncError() => SimpleErrorWidget(
        onTap: () {
          final notifier = ref.read(driversPaymentControllerProvider.notifier);
          notifier.fetchDrivers();
          notifier.getCustomerBalance();
        },
      ),
    };
  }
}
