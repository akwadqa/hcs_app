// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drivers_payment_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DriversPaymentController)
final driversPaymentControllerProvider = DriversPaymentControllerProvider._();

final class DriversPaymentControllerProvider
    extends $NotifierProvider<DriversPaymentController, DriverPaymentState> {
  DriversPaymentControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'driversPaymentControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$driversPaymentControllerHash();

  @$internal
  @override
  DriversPaymentController create() => DriversPaymentController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DriverPaymentState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DriverPaymentState>(value),
    );
  }
}

String _$driversPaymentControllerHash() =>
    r'545f6d829405b0d4e84d79ba3068d41f70bec36f';

abstract class _$DriversPaymentController
    extends $Notifier<DriverPaymentState> {
  DriverPaymentState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DriverPaymentState, DriverPaymentState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DriverPaymentState, DriverPaymentState>,
              DriverPaymentState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
