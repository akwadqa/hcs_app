// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deep_clean_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeepCleanController)
final deepCleanControllerProvider = DeepCleanControllerProvider._();

final class DeepCleanControllerProvider
    extends $NotifierProvider<DeepCleanController, DeepCleanState> {
  DeepCleanControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deepCleanControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deepCleanControllerHash();

  @$internal
  @override
  DeepCleanController create() => DeepCleanController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeepCleanState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeepCleanState>(value),
    );
  }
}

String _$deepCleanControllerHash() =>
    r'3309b4c919eaf7688ac4671bf28a37c322a182e8';

abstract class _$DeepCleanController extends $Notifier<DeepCleanState> {
  DeepCleanState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeepCleanState, DeepCleanState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeepCleanState, DeepCleanState>,
              DeepCleanState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
