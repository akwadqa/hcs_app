// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employees_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Available employees (search + pagination), service category, overtime
/// hours and the selected employees.
///
/// Known behavior kept on purpose: every update except a successful fetch
/// clears [EmployeesState.currentEmployeesPage].

@ProviderFor(EmployeesController)
final employeesControllerProvider = EmployeesControllerProvider._();

/// Available employees (search + pagination), service category, overtime
/// hours and the selected employees.
///
/// Known behavior kept on purpose: every update except a successful fetch
/// clears [EmployeesState.currentEmployeesPage].
final class EmployeesControllerProvider
    extends $NotifierProvider<EmployeesController, EmployeesState> {
  /// Available employees (search + pagination), service category, overtime
  /// hours and the selected employees.
  ///
  /// Known behavior kept on purpose: every update except a successful fetch
  /// clears [EmployeesState.currentEmployeesPage].
  EmployeesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'employeesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$employeesControllerHash();

  @$internal
  @override
  EmployeesController create() => EmployeesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EmployeesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EmployeesState>(value),
    );
  }
}

String _$employeesControllerHash() =>
    r'fe2bd1107826b23304786e4a1f888d7be67ef56d';

/// Available employees (search + pagination), service category, overtime
/// hours and the selected employees.
///
/// Known behavior kept on purpose: every update except a successful fetch
/// clears [EmployeesState.currentEmployeesPage].

abstract class _$EmployeesController extends $Notifier<EmployeesState> {
  EmployeesState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EmployeesState, EmployeesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EmployeesState, EmployeesState>,
              EmployeesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
