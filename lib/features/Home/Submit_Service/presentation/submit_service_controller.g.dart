// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_service_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SubmitServiceController)
final submitServiceControllerProvider = SubmitServiceControllerProvider._();

final class SubmitServiceControllerProvider
    extends $NotifierProvider<SubmitServiceController, SubmitServiceState> {
  SubmitServiceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitServiceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitServiceControllerHash();

  @$internal
  @override
  SubmitServiceController create() => SubmitServiceController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitServiceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitServiceState>(value),
    );
  }
}

String _$submitServiceControllerHash() =>
    r'89c6540e3cd171acbe7b33a4c75143d63a5c06d0';

abstract class _$SubmitServiceController extends $Notifier<SubmitServiceState> {
  SubmitServiceState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SubmitServiceState, SubmitServiceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SubmitServiceState, SubmitServiceState>,
              SubmitServiceState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
