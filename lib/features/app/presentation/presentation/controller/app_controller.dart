import 'dart:async';

import 'package:hcs/features/app/data/repository/app_data_repository.dart';
import 'package:hcs/features/app/presentation/app_service.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_controller.g.dart';

@Riverpod(keepAlive: true)
class AppController extends _$AppController {
  @override
  FutureOr<void> build() {}

  Future<void> checkAppVersion() async {
    final appRepository = ref.read(appDataRepositoryProvider);
    try {
      final result = await appRepository.getAppVersion();
      if (!ref.mounted) return;
      final versionUpdate = result.data;
      if (versionUpdate == null) throw AppException(result.message);
      await ref.read(appServiceProvider.notifier).checkAppVersion(versionUpdate);
    } catch (e, st) {
      if (!ref.mounted) return;
      state = AsyncError(e, st);
    }
  }
}
