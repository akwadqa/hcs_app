// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Central booking state: service type, package, shift, dates, week days and
/// the Packages visits (generated / assigned dates and employees per date).

@ProviderFor(AvailabilityController)
final availabilityControllerProvider = AvailabilityControllerProvider._();

/// Central booking state: service type, package, shift, dates, week days and
/// the Packages visits (generated / assigned dates and employees per date).
final class AvailabilityControllerProvider
    extends $NotifierProvider<AvailabilityController, ServiceConfigState> {
  /// Central booking state: service type, package, shift, dates, week days and
  /// the Packages visits (generated / assigned dates and employees per date).
  AvailabilityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availabilityControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availabilityControllerHash();

  @$internal
  @override
  AvailabilityController create() => AvailabilityController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServiceConfigState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServiceConfigState>(value),
    );
  }
}

String _$availabilityControllerHash() =>
    r'5d2d6c01d344783fde21c30a25aca8da3ff12197';

/// Central booking state: service type, package, shift, dates, week days and
/// the Packages visits (generated / assigned dates and employees per date).

abstract class _$AvailabilityController extends $Notifier<ServiceConfigState> {
  ServiceConfigState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ServiceConfigState, ServiceConfigState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServiceConfigState, ServiceConfigState>,
              ServiceConfigState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
