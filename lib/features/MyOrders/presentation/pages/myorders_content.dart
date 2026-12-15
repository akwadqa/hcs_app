import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/search_field.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/custom_date_orders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/controllers/myorders_controller.dart';
import 'package:hcs/features/MyOrders/presentation/pages/custom_order_date_widget.dart';
import 'package:hcs/features/MyOrders/presentation/pages/today_orders_section.dart';
import 'package:hcs/features/MyOrders/presentation/pages/tomorrow_orders_section.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_strings.dart';
import 'package:hcs/features/MyOrders/presentation/utils/my_orders_tabs.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';

@RoutePage()
class MyOrdersContentScreen extends ConsumerStatefulWidget {
  const MyOrdersContentScreen({super.key});

  @override
  ConsumerState<MyOrdersContentScreen> createState() => _MyOrdersContentState();
}

class _MyOrdersContentState extends ConsumerState<MyOrdersContentScreen>
    with TickerProviderStateMixin {
  static const int _datePickerYearsRange = 2;

  late final TabController _tabController;
  late final TextEditingController _searchController;
  DateTime? _pickedDate;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: MyOrdersTabs.count,
      vsync: this,
      initialIndex: MyOrdersTabs.today,
    );
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// The "Pick date" tab opens a date picker; cancelling it returns to the
  /// previous tab.
  Future<void> _handleTabTap(int index) async {
    if (index != MyOrdersTabs.customDate) return;

    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - _datePickerYearsRange),
      lastDate: DateTime(now.year + _datePickerYearsRange),
      initialDate: _pickedDate ?? now,
    );
    if (!mounted) return;

    if (picked == null) {
      _tabController.index = _tabController.previousIndex;
      return;
    }

    final selected = DateTime(picked.year, picked.month, picked.day);
    setState(() => _pickedDate = selected);

    await ref
        .read(customDateOrdersControllerProvider.notifier)
        .selectDate(selected);
    if (!mounted) return;

    _tabController.index = MyOrdersTabs.customDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        hasBackArrow: false,
        title: context.tr(AppStrings.myOrders),
        withTabs: true,
        withouTitle: true,
        onTabTap: _handleTabTap,
        tabController: _tabController,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchField(
              hintText: context.tr(MyOrdersStrings.searchHint),
              controller: _searchController,
              tabIndex: _tabController.index,
              onFieldSubmitted: (value) => ref
                  .read(myOrdersControllerProvider.notifier)
                  .searchOrder(
                    searchedOrder: value,
                    tabIndex: _tabController.index,
                  ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                CustomDateOrdersScreen(),
                AcceptedOrdersScreen(),
                CanceledOrdersScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
