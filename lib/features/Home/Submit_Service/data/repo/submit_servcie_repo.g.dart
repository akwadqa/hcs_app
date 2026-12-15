// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_servcie_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(submitServiceRepository)
final submitServiceRepositoryProvider = SubmitServiceRepositoryProvider._();

final class SubmitServiceRepositoryProvider
    extends
        $FunctionalProvider<
          SubmitServiceRepository,
          SubmitServiceRepository,
          SubmitServiceRepository
        >
    with $Provider<SubmitServiceRepository> {
  SubmitServiceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitServiceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitServiceRepositoryHash();

  @$internal
  @override
  $ProviderElement<SubmitServiceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubmitServiceRepository create(Ref ref) {
    return submitServiceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitServiceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitServiceRepository>(value),
    );
  }
}

String _$submitServiceRepositoryHash() =>
    r'd9b4c3cfad054738b0c3e83a8cfe4e7847be88be';
