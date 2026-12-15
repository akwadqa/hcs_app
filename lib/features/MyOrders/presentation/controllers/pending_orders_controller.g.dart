// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_orders_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PendingOrdersController)
final pendingOrdersControllerProvider = PendingOrdersControllerProvider._();

final class PendingOrdersControllerProvider
    extends $AsyncNotifierProvider<PendingOrdersController, List<Order>?> {
  PendingOrdersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingOrdersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingOrdersControllerHash();

  @$internal
  @override
  PendingOrdersController create() => PendingOrdersController();
}

String _$pendingOrdersControllerHash() =>
    r'0b5e95e82946be528e72a894479477a353e562ad';

abstract class _$PendingOrdersController extends $AsyncNotifier<List<Order>?> {
  FutureOr<List<Order>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Order>?>, List<Order>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Order>?>, List<Order>?>,
              AsyncValue<List<Order>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
