import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Auth/presentation/controller/auth_controller.dart';
import 'package:hcs/features/settings/presentation/utils/settings_strings.dart';
import 'package:hcs/features/settings/presentation/widgets/settings/settings_screen_menu_item.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';

@RoutePage()
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<void>>(authControllerProvider, (previous, next) {
      if (next is AsyncData) {
        context.router.replaceAll([const IntroRoute()]);
      } else if (next is AsyncError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error.toString())));
      }
    });
    final isLoggingOut = ref.watch(
      authControllerProvider.select((state) => state is AsyncLoading),
    );

    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: false,
        withouTitle: true,
        title: context.tr(AppStrings.settings),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SettingsScreenMenuItem(
                    title: context.tr(SettingsStrings.report),
                    onTap: () => context.router.push(const ReportRoute()),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 26.w,
                      vertical: 25.h,
                    ),
                    child: CustomButton(
                      title: context.tr(AppStrings.logOut),
                      onPressed: isLoggingOut
                          ? null
                          : () =>
                                ref.read(authControllerProvider.notifier).logout(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
