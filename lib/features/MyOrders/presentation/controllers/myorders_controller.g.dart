// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'myorders_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the order filters and dispatches search / filters to the orders
/// controller of the visible tab.

@ProviderFor(MyOrdersController)
final myOrdersControllerProvider = MyOrdersControllerProvider._();

/// Holds the order filters and dispatches search / filters to the orders
/// controller of the visible tab.
final class MyOrdersControllerProvider
    extends $NotifierProvider<MyOrdersController, OrdersFilterState> {
  /// Holds the order filters and dispatches search / filters to the orders
  /// controller of the visible tab.
  MyOrdersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myOrdersControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myOrdersControllerHash();

  @$internal
  @override
  MyOrdersController create() => MyOrdersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersFilterState>(value),
    );
  }
}

String _$myOrdersControllerHash() =>
    r'bbe67650cd6168ae480f894543e1d5b1cefa68d1';

/// Holds the order filters and dispatches search / filters to the orders
/// controller of the visible tab.

abstract class _$MyOrdersController extends $Notifier<OrdersFilterState> {
  OrdersFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OrdersFilterState, OrdersFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OrdersFilterState, OrdersFilterState>,
              OrdersFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
