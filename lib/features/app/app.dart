import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/app/presentation/presentation/controller/app_controller.dart';
import 'package:hcs/src/localization/current_language.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router_provider.dart';
import 'package:hcs/src/theme/app_theme.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    Future(() {
      if (!mounted) return;
      ref
          .read(currentLanguageProvider.notifier)
          .changeLanguage(context, context.locale.languageCode);
    });
    Future(() {
      if (!mounted) return;
      ref.read(currentLanguageProvider.notifier).getLanguage(context);
      ref.read(appControllerProvider.notifier).checkAppVersion();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appRouter = ref.watch(appRouterProvider);
    final currentLanguage = ref.watch(currentLanguageProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerDelegate: appRouter.delegate(
        deepLinkBuilder: (deepLink) => DeepLink.defaultPath,
      ),
      routeInformationParser: appRouter.defaultRouteParser(),
      theme: ref.watch(appThemeProvider),
      onGenerateTitle: (context) => context.tr(AppStrings.appName),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: Locale(currentLanguage),
    );
  }
}
