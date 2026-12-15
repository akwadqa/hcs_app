// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_orders_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Paginated orders of the "Today" tab, filtered on the server.

@ProviderFor(TodayOrdersController)
final todayOrdersControllerProvider = TodayOrdersControllerProvider._();

/// Paginated orders of the "Today" tab, filtered on the server.
final class TodayOrdersControllerProvider
    extends $NotifierProvider<TodayOrdersController, OrdersListState> {
  /// Paginated orders of the "Today" tab, filtered on the server.
  TodayOrdersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayOrdersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayOrdersControllerHash();

  @$internal
  @override
  TodayOrdersController create() => TodayOrdersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersListState>(value),
    );
  }
}

String _$todayOrdersControllerHash() =>
    r'8db91d78320e586b089cd3c7b9be8d4788647c57';

/// Paginated orders of the "Today" tab, filtered on the server.

abstract class _$TodayOrdersController extends $Notifier<OrdersListState> {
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
