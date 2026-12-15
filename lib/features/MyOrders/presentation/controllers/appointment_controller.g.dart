// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Paginated staff appointment logs of one order.

@ProviderFor(AppointmentController)
final appointmentControllerProvider = AppointmentControllerProvider._();

/// Paginated staff appointment logs of one order.
final class AppointmentControllerProvider
    extends $NotifierProvider<AppointmentController, AppointmentState> {
  /// Paginated staff appointment logs of one order.
  AppointmentControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appointmentControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appointmentControllerHash();

  @$internal
  @override
  AppointmentController create() => AppointmentController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppointmentState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppointmentState>(value),
    );
  }
}

String _$appointmentControllerHash() =>
    r'181e00df04f71c4b772316efda3f7b0ca90951e4';

/// Paginated staff appointment logs of one order.

abstract class _$AppointmentController extends $Notifier<AppointmentState> {
  AppointmentState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppointmentState, AppointmentState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppointmentState, AppointmentState>,
              AppointmentState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
