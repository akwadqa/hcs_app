import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/customer_screen/customer_screen_list.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/customer_screen/customer_screen_next_button.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/customer_screen/customer_screen_search_bar.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class CustomerScreen extends ConsumerStatefulWidget {
  final ServiceType serviceType;
  const CustomerScreen({super.key, required this.serviceType});

  @override
  ConsumerState<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends ConsumerState<CustomerScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Future(
      () => ref.read(customerControllerProvider.notifier).fetchCostumers(),
    );
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final position = _scrollController.position;
    final hasNextPage =
        ref.read(customerControllerProvider).currentCustomersPage != null;
    if (position.pixels == position.maxScrollExtent && hasNextPage) {
      ref.read(customerControllerProvider.notifier).onLoadMoreCostumers();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customers = ref.watch(
      customerControllerProvider.select((s) => s.customers),
    );

    return Scaffold(
      appBar: CustomAppbar(hasBackArrow: true),
      body: customers.when(
        data: (_) => _CustomerScreenContent(
          serviceType: widget.serviceType,
          scrollController: _scrollController,
        ),
        loading: () => const Center(child: FadeCircleLoadingIndicator()),
        error: (_, _) => AppErrorWidget(
          onTap: () =>
              ref.read(customerControllerProvider.notifier).fetchCostumers(),
        ),
      ),
    );
  }
}

class _CustomerScreenContent extends StatelessWidget {
  const _CustomerScreenContent({
    required this.serviceType,
    required this.scrollController,
  });

  final ServiceType serviceType;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 16.h),
      child: Column(
        children: [
          const CustomerScreenSearchBar(),
          22.verticalSpace,
          Text(
            context.tr(AppStrings.customers),
            style: AppTextStyle.poppinsMedium16,
          ),
          16.verticalSpace,
          Expanded(child: CustomerScreenList(scrollController: scrollController)),
          Padding(
            padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
            child: CustomerScreenNextButton(serviceType: serviceType),
          ),
        ],
      ),
    );
  }
}
