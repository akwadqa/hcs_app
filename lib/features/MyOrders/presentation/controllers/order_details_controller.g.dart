// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrderDetailsController)
final orderDetailsControllerProvider = OrderDetailsControllerProvider._();

final class OrderDetailsControllerProvider
    extends $NotifierProvider<OrderDetailsController, OrderDetailsState> {
  OrderDetailsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderDetailsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderDetailsControllerHash();

  @$internal
  @override
  OrderDetailsController create() => OrderDetailsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrderDetailsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrderDetailsState>(value),
    );
  }
}

String _$orderDetailsControllerHash() =>
    r'1186f73f444271c85b95acc5913fbfe743f1a5e6';

abstract class _$OrderDetailsController extends $Notifier<OrderDetailsState> {
  OrderDetailsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OrderDetailsState, OrderDetailsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OrderDetailsState, OrderDetailsState>,
              OrderDetailsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
