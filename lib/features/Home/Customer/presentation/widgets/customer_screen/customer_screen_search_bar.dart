import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/utils/customer_strings.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/add_customer_dialog.dart';
import 'package:hcs/features/Home/Employees/presentation/widgets/search_field.dart';
import 'package:hcs/src/theme/app_colors.dart';

/// Customer search field and the "add customer" button.
class CustomerScreenSearchBar extends ConsumerStatefulWidget {
  const CustomerScreenSearchBar({super.key});

  @override
  ConsumerState<CustomerScreenSearchBar> createState() =>
      _CustomerScreenSearchBarState();
}

class _CustomerScreenSearchBarState
    extends ConsumerState<CustomerScreenSearchBar> {
  static const int _searchFlex = 8;
  static const int _addButtonFlex = 2;

  late final TextEditingController _searchController = TextEditingController(
    text: ref.read(customerControllerProvider).customerSearchedFor,
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: _searchFlex,
          child: SearchField(
            hintText: CustomerStrings.searchCustomers.tr(),
            controller: _searchController,
            onFieldSubmitted: (value) => ref
                .read(customerControllerProvider.notifier)
                .searchCustomer(value),
          ),
        ),
        Expanded(
          flex: _addButtonFlex,
          child: Padding(
            padding: EdgeInsets.only(left: 8.w),
            child: Container(
              height: kMinInteractiveDimension,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.transparent),
              ),
              child: IconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const AddCustomerDialog(),
                ),
                icon: const Icon(Icons.person_add),
                color: Theme.of(context).iconTheme.color,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
