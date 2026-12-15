// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_date_orders_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Paginated orders of the "Pick date" tab. Nothing is loaded until a date
/// is picked.

@ProviderFor(CustomDateOrdersController)
final customDateOrdersControllerProvider =
    CustomDateOrdersControllerProvider._();

/// Paginated orders of the "Pick date" tab. Nothing is loaded until a date
/// is picked.
final class CustomDateOrdersControllerProvider
    extends $NotifierProvider<CustomDateOrdersController, OrdersListState> {
  /// Paginated orders of the "Pick date" tab. Nothing is loaded until a date
  /// is picked.
  CustomDateOrdersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customDateOrdersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customDateOrdersControllerHash();

  @$internal
  @override
  CustomDateOrdersController create() => CustomDateOrdersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersListState>(value),
    );
  }
}

String _$customDateOrdersControllerHash() =>
    r'5f90c638b65463db49ea0a05ee7412d5c728c555';

/// Paginated orders of the "Pick date" tab. Nothing is loaded until a date
/// is picked.

abstract class _$CustomDateOrdersController extends $Notifier<OrdersListState> {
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
