import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Auth/application/auth_service.dart';
import 'package:hcs/src/constants/services_urls.dart';
import 'package:hcs/src/riverpod_observer.dart';

abstract class AppInitializer {
  static const String _envFile = 'lib/src/constants/Api/app.env';
  static const Duration _minSplashDuration = Duration(milliseconds: 2000);
  static const Duration _extraSplashDelay = Duration(milliseconds: 2000);

  static Future<void> init() async {
    final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
    await dotenv.load(fileName: _envFile);
    ServicesUrls.init();
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
    await EasyLocalization.ensureInitialized();
  }

  /// Creates the root container and preloads providers that the rest of the
  /// app reads synchronously (`requireValue`).
  static Future<ProviderContainer> initializeProviders() async {
    final container = ProviderContainer(
      observers: [RiverpodObserver()],
      // Riverpod 3 retries failing providers by default; keep the
      // pre-Riverpod-3 behavior (no automatic retry).
      retry: (_, _) => null,
    );
    await container.read(sharedPreferencesProvider.future);
    return container;
  }

  static Future<void> handleSplashScreen() async {
    final startTime = DateTime.now();
    final loadDuration = DateTime.now().difference(startTime);
    if (loadDuration < _minSplashDuration) {
      await Future.delayed(_minSplashDuration - loadDuration);
    }
    await Future.delayed(_extraSplashDelay);
    FlutterNativeSplash.remove();
  }

  static Future<void> lockPortrait() {
    return SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
}
