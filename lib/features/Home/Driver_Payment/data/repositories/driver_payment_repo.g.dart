// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_payment_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(driverPaymentRepository)
final driverPaymentRepositoryProvider = DriverPaymentRepositoryProvider._();

final class DriverPaymentRepositoryProvider
    extends
        $FunctionalProvider<
          DriverPaymentRepository,
          DriverPaymentRepository,
          DriverPaymentRepository
        >
    with $Provider<DriverPaymentRepository> {
  DriverPaymentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'driverPaymentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$driverPaymentRepositoryHash();

  @$internal
  @override
  $ProviderElement<DriverPaymentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DriverPaymentRepository create(Ref ref) {
    return driverPaymentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DriverPaymentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DriverPaymentRepository>(value),
    );
  }
}

String _$driverPaymentRepositoryHash() =>
    r'43f26b671fb37c04233f554769b7989f9c63d5c7';
