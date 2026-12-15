import 'dart:io';

import 'package:hcs/features/app/domain/version_update.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router_provider.dart';
import 'package:hcs/src/shared_widgets/app_dialogs.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_service.g.dart';

@riverpod
class AppService extends _$AppService {
  static const String _versionSeparator = '.';

  @override
  void build() {}

  /// Shows an optional or forced update dialog when the installed version is
  /// lower than the one returned by the backend.
  Future<void> checkAppVersion(VersionUpdate versionUpdate) async {
    final navigatorKey = ref.read(appRouterProvider).navigatorKey;
    final info = await PackageInfo.fromPlatform();
    final currentVersion = info.version;

    final latestVersion = Platform.isAndroid
        ? versionUpdate.appAndroidVersion
        : versionUpdate.appIosVersion;
    if (!_isVersionLower(currentVersion, latestVersion)) return;

    final updateRequired = versionUpdate.appUpdateRequired ?? false;
    final title = updateRequired
        ? AppStrings.updateTitleRequired
        : AppStrings.updateTitleOptional;
    final message =
        versionUpdate.appUpdateMessage ??
        (updateRequired
            ? AppStrings.updateMessageRequired
            : AppStrings.updateMessageOptional);
    final url = Platform.isAndroid
        ? versionUpdate.appAndroidUrl
        : versionUpdate.appIosUrl;

    // A forced update without a store link cannot be completed.
    if (url == null && updateRequired) return;

    final context = navigatorKey.currentContext;
    if (context == null || !context.mounted) return;

    AppDialogs.showUpdateDialog(
      context,
      title,
      message,
      url ?? '',
      updateRequired,
    );
  }

  /// Compares dotted versions part by part. A malformed version is treated
  /// as "not lower".
  bool _isVersionLower(String current, String latest) {
    final currParts = _parseVersion(current);
    final latestParts = _parseVersion(latest);
    if (currParts == null || latestParts == null) return false;
    for (var i = 0; i < currParts.length; i++) {
      if (i >= latestParts.length) return false;
      if (currParts[i] < latestParts[i]) return true;
      if (currParts[i] > latestParts[i]) return false;
    }
    return currParts.length < latestParts.length;
  }

  List<int>? _parseVersion(String version) {
    final parts = <int>[];
    for (final part in version.split(_versionSeparator)) {
      final value = int.tryParse(part);
      if (value == null) return null;
      parts.add(value);
    }
    return parts;
  }
}
