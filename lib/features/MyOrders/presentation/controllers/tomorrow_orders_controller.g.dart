// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tomorrow_orders_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Paginated orders of the "Tomorrow" tab, filtered on the server.

@ProviderFor(TomorrowOrdersController)
final tomorrowOrdersControllerProvider = TomorrowOrdersControllerProvider._();

/// Paginated orders of the "Tomorrow" tab, filtered on the server.
final class TomorrowOrdersControllerProvider
    extends $NotifierProvider<TomorrowOrdersController, OrdersListState> {
  /// Paginated orders of the "Tomorrow" tab, filtered on the server.
  TomorrowOrdersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tomorrowOrdersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tomorrowOrdersControllerHash();

  @$internal
  @override
  TomorrowOrdersController create() => TomorrowOrdersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersListState>(value),
    );
  }
}

String _$tomorrowOrdersControllerHash() =>
    r'9d5f5bd7c7687a898aea1a13894e4ffb6b110bd3';

/// Paginated orders of the "Tomorrow" tab, filtered on the server.

abstract class _$TomorrowOrdersController extends $Notifier<OrdersListState> {
  OrdersListState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OrdersListState, OrdersListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OrdersListState, OrdersListState>,
              OrdersListState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
