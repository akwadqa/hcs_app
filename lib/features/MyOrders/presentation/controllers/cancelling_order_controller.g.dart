// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancelling_order_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cancels an order. `AsyncData(null)` means idle or cancelled.

@ProviderFor(CancellingOrderController)
final cancellingOrderControllerProvider = CancellingOrderControllerProvider._();

/// Cancels an order. `AsyncData(null)` means idle or cancelled.
final class CancellingOrderControllerProvider
    extends $AsyncNotifierProvider<CancellingOrderController, void> {
  /// Cancels an order. `AsyncData(null)` means idle or cancelled.
  CancellingOrderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cancellingOrderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cancellingOrderControllerHash();

  @$internal
  @override
  CancellingOrderController create() => CancellingOrderController();
}

String _$cancellingOrderControllerHash() =>
    r'feac705d86d81d48bd7affd34ef84e5f81111efe';

/// Cancels an order. `AsyncData(null)` means idle or cancelled.

abstract class _$CancellingOrderController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
