import 'dart:async';

import 'package:hcs/features/Auth/application/auth_service.dart';
import 'package:hcs/features/Auth/data/models/login_params.dart';
import 'package:hcs/features/Auth/data/repo/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

/// `AsyncData(null)` = idle / last action succeeded.
@riverpod
class AuthController extends _$AuthController {
  /// The backend does not return a user id, so `0` is saved (known behavior).
  static const int _savedUserId = 0;

  @override
  FutureOr<void> build() {}

  Future<void> login(LoginParams params) async {
    final authRepository = ref.read(authRepositoryProvider);
    final userData = ref.read(userDataProvider.notifier);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final (token, fullName) = await authRepository.login(params);
      // Not awaited on purpose: the success state is emitted right away,
      // as before.
      unawaited(userData.setData(token, fullName, _savedUserId));
    });
    if (!ref.mounted) return;
    state = result;
  }

  Future<void> logout() async {
    final userData = ref.read(userDataProvider.notifier);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      unawaited(userData.removeData());
    });
    if (!ref.mounted) return;
    state = result;
  }

  Future<void> forgotPassword(String email) async {
    final authRepository = ref.read(authRepositoryProvider);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await authRepository.forgotPassword(email);
    });
    if (!ref.mounted) return;
    state = result;
  }
}
