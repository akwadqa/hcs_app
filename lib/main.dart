import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/di/app_initializer.dart';

import 'features/app/app.dart';

const Size _designSize = Size(393, 852);
const List<Locale> _supportedLocales = [Locale('en'), Locale('ar')];
const String _translationsPath = 'assets/translations';

Future<void> main() async {
  await AppInitializer.init();
  final container = await AppInitializer.initializeProviders();
  await AppInitializer.handleSplashScreen();
  await AppInitializer.lockPortrait();

  runApp(
    ScreenUtilInit(
      designSize: _designSize,
      builder: (_, _) => UncontrolledProviderScope(
        container: container,
        child: EasyLocalization(
          supportedLocales: _supportedLocales,
          path: _translationsPath,
          child: const App(),
        ),
      ),
    ),
  );
}
