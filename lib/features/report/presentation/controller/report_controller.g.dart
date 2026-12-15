// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReportController)
final reportControllerProvider = ReportControllerProvider._();

final class ReportControllerProvider
    extends $AsyncNotifierProvider<ReportController, OrdersReport?> {
  ReportControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reportControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reportControllerHash();

  @$internal
  @override
  ReportController create() => ReportController();
}

String _$reportControllerHash() => r'f5e18be885a036f0b7ac0e699e34851559e854b6';

abstract class _$ReportController extends $AsyncNotifier<OrdersReport?> {
  FutureOr<OrdersReport?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OrdersReport?>, OrdersReport?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrdersReport?>, OrdersReport?>,
              AsyncValue<OrdersReport?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
