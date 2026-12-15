// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deep_clean_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deepCleanRepository)
final deepCleanRepositoryProvider = DeepCleanRepositoryProvider._();

final class DeepCleanRepositoryProvider
    extends
        $FunctionalProvider<
          DeepCleanRepository,
          DeepCleanRepository,
          DeepCleanRepository
        >
    with $Provider<DeepCleanRepository> {
  DeepCleanRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deepCleanRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deepCleanRepositoryHash();

  @$internal
  @override
  $ProviderElement<DeepCleanRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeepCleanRepository create(Ref ref) {
    return deepCleanRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeepCleanRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeepCleanRepository>(value),
    );
  }
}

String _$deepCleanRepositoryHash() =>
    r'b0a282096753d18893c4759d8e36d2560b7f10c9';
