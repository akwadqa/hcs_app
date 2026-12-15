// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'myorders_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(myOrdersRepository)
final myOrdersRepositoryProvider = MyOrdersRepositoryProvider._();

final class MyOrdersRepositoryProvider
    extends
        $FunctionalProvider<
          MyOrdersRepository,
          MyOrdersRepository,
          MyOrdersRepository
        >
    with $Provider<MyOrdersRepository> {
  MyOrdersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myOrdersRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myOrdersRepositoryHash();

  @$internal
  @override
  $ProviderElement<MyOrdersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MyOrdersRepository create(Ref ref) {
    return myOrdersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MyOrdersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MyOrdersRepository>(value),
    );
  }
}

String _$myOrdersRepositoryHash() =>
    r'cc18148e2c24837e3e143bd5cf3d4175ac7000cf';
