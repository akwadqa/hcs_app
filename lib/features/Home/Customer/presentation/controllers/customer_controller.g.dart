// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Customer list (search + pagination), selected customer and add customer.
///
/// Known behavior kept on purpose: loading, searching or paginating the list
/// clears [CustomerState.selectedCustomer], and selecting a customer clears
/// [CustomerState.currentCustomersPage] (no more pages are loaded after it).

@ProviderFor(CustomerController)
final customerControllerProvider = CustomerControllerProvider._();

/// Customer list (search + pagination), selected customer and add customer.
///
/// Known behavior kept on purpose: loading, searching or paginating the list
/// clears [CustomerState.selectedCustomer], and selecting a customer clears
/// [CustomerState.currentCustomersPage] (no more pages are loaded after it).
final class CustomerControllerProvider
    extends $NotifierProvider<CustomerController, CustomerState> {
  /// Customer list (search + pagination), selected customer and add customer.
  ///
  /// Known behavior kept on purpose: loading, searching or paginating the list
  /// clears [CustomerState.selectedCustomer], and selecting a customer clears
  /// [CustomerState.currentCustomersPage] (no more pages are loaded after it).
  CustomerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerControllerHash();

  @$internal
  @override
  CustomerController create() => CustomerController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerState>(value),
    );
  }
}

String _$customerControllerHash() =>
    r'fdfbe3dd49d147ff0ac2b9a12660233eac36f9b6';

/// Customer list (search + pagination), selected customer and add customer.
///
/// Known behavior kept on purpose: loading, searching or paginating the list
/// clears [CustomerState.selectedCustomer], and selecting a customer clears
/// [CustomerState.currentCustomersPage] (no more pages are loaded after it).

abstract class _$CustomerController extends $Notifier<CustomerState> {
  CustomerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CustomerState, CustomerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CustomerState, CustomerState>,
              CustomerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
