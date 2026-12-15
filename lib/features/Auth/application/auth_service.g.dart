// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences>,
          SharedPreferences,
          FutureOr<SharedPreferences>
        >
    with
        $FutureModifier<SharedPreferences>,
        $FutureProvider<SharedPreferences> {
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences> create(Ref ref) {
    return sharedPreferences(ref);
  }
}

String _$sharedPreferencesHash() => r'ad13470fe866595ad0f58a3e26f11048d94ef22e';

/// Saved session: `(token, userName, userId)`, or `null` when logged out.

@ProviderFor(UserData)
final userDataProvider = UserDataProvider._();

/// Saved session: `(token, userName, userId)`, or `null` when logged out.
final class UserDataProvider
    extends $NotifierProvider<UserData, (String, String, int)?> {
  /// Saved session: `(token, userName, userId)`, or `null` when logged out.
  UserDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userDataProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userDataHash();

  @$internal
  @override
  UserData create() => UserData();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue((String, String, int)? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<(String, String, int)?>(value),
    );
  }
}

String _$userDataHash() => r'5c3a86b4feaad537eff11fc16786f88ce7de534d';

/// Saved session: `(token, userName, userId)`, or `null` when logged out.

abstract class _$UserData extends $Notifier<(String, String, int)?> {
  (String, String, int)? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<(String, String, int)?, (String, String, int)?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<(String, String, int)?, (String, String, int)?>,
              (String, String, int)?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(isAuthinticated)
final isAuthinticatedProvider = IsAuthinticatedProvider._();

final class IsAuthinticatedProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsAuthinticatedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAuthinticatedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAuthinticatedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isAuthinticated(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isAuthinticatedHash() => r'bb61e135032f2caf548f5a8134fba0d62bc89be9';
