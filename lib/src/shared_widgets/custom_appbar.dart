import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Auth/application/auth_service.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_back_arrow_widget.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    this.hasBackArrow = false,
    this.isHome = false,
    this.withTabs = false,
    this.withouTitle = false,
    this.actions,
    this.title,
    this.tabController,
    this.onTabTap,
  });

  final bool hasBackArrow;
  final bool isHome;
  final bool withouTitle;
  final bool withTabs;
  final String? title;
  final List<Widget>? actions;
  final TabController? tabController;
  final ValueChanged<int>? onTabTap;

  static const double _tabBarHeight = 48;

  @override
  Widget build(BuildContext context) {
    final tabController = this.tabController;
    return AppBar(
      key: UniqueKey(),
      leading: !isHome && hasBackArrow ? const CustomBackArrowWidget() : null,
      centerTitle: true,
      backgroundColor: AppColors.white,
      elevation: 0,
      bottom: withTabs && tabController != null
          ? _CustomAppbarTabs(controller: tabController, onTap: onTabTap)
          : null,
      title: withouTitle
          ? _CustomAppbarUserRow(isHome: isHome)
          : _CustomAppbarTitle(title: title, isHome: isHome),
      actions: isHome ? null : actions,
      actionsPadding: EdgeInsets.symmetric(horizontal: 31.w),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    withTabs ? kToolbarHeight + _tabBarHeight : kToolbarHeight,
  );
}

TextStyle get _titleStyle =>
    AppTextStyle.poppinsSemiBold16.copyWith(color: AppColors.blueText);

class _CustomAppbarTabs extends StatelessWidget implements PreferredSizeWidget {
  const _CustomAppbarTabs({required this.controller, this.onTap});

  final TabController controller;
  final ValueChanged<int>? onTap;

  @override
  Size get preferredSize =>
      Size.fromHeight(CustomAppbar._tabBarHeight.h);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        color: AppColors.tabBarColor,
        child: TabBar(
          controller: controller,
          labelColor: AppColors.blueTitle,
          unselectedLabelColor: AppColors.greyText,
          indicatorColor: AppColors.blueTitle,
          onTap: onTap,
          labelStyle: AppTextStyle.poppinsMedium16,
          unselectedLabelStyle: AppTextStyle.poppinsMedium16,
          tabs: [
            const Tab(
              icon: Icon(Icons.date_range_outlined, color: AppColors.primary),
            ),
            Tab(text: AppStrings.today.tr()),
            Tab(text: AppStrings.tomorrow.tr()),
          ],
        ),
      ),
    );
  }
}

class _CustomAppbarUserRow extends ConsumerWidget {
  const _CustomAppbarUserRow({required this.isHome});

  final bool isHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userDataProvider.select((user) => user?.$2));
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.person, color: AppColors.blueTitle),
            10.horizontalSpace,
            Text(userName ?? AppStrings.supervisor.tr(), style: _titleStyle),
          ],
        ),
        if (isHome) const _CustomAppbarLogo(),
      ],
    );
  }
}

class _CustomAppbarTitle extends ConsumerWidget {
  const _CustomAppbarTitle({required this.title, required this.isHome});

  final String? title;
  final bool isHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = this.title;
    if (title != null) return Text(title, style: _titleStyle);

    if (isHome) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _CustomAppbarLogo(),
          SizedBox(width: 8.w),
          Text(
            AppStrings.serviceTitle.tr(
              args: [ServiceType.home.labelKey.tr()],
            ),
            style: AppTextStyle.poppinsSemiBold14.copyWith(
              color: AppColors.blueText,
            ),
          ),
        ],
      );
    }

    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select(
        (state) => state.selectedServiceType,
      ),
    );
    final serviceLabel = selectedServiceType == null
        ? ''
        : ServiceType.fromApiValue(selectedServiceType).labelKey.tr();
    return Text(
      AppStrings.serviceTitle.tr(args: [serviceLabel]),
      style: _titleStyle,
    );
  }
}

class _CustomAppbarLogo extends StatelessWidget {
  const _CustomAppbarLogo();

  @override
  Widget build(BuildContext context) {
    return Assets.images.logo.image(
      height: 50.h,
      width: 70.w,
      fit: BoxFit.fitWidth,
    );
  }
}
