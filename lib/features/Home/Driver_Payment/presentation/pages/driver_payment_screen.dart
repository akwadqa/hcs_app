import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_balance_section.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_cost_section.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_divider.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_driver_section.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/driver_payment/driver_payment_screen_submit_button.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/paginated_dropdown_drivers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/widgets/payment_method_chips.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/theme/app_text_style.dart';

@RoutePage()
class DriverPaymentScreen extends ConsumerStatefulWidget {
  const DriverPaymentScreen({super.key});

  @override
  ConsumerState<DriverPaymentScreen> createState() =>
      _DriverPaymentScreenState();
}

class _DriverPaymentScreenState extends ConsumerState<DriverPaymentScreen> {
  static const int _noteLines = 3;

  final _dropdownKey = GlobalKey<PaginatedDriverDropdownState>();
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final notifier = ref.read(driversPaymentControllerProvider.notifier);
      notifier.fetchDrivers();
      notifier.getDiscountType();
      notifier.getCustomerBalance();
    });
    _noteController = TextEditingController(
      text: ref.read(driversPaymentControllerProvider).note,
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          _dropdownKey.currentState?.closeOverlay(),
      child: Scaffold(
        appBar: const CustomAppbar(hasBackArrow: true),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                24.verticalSpace,
                Text(
                  AppStrings.driverName.tr(),
                  style: AppTextStyle.poppinsMedium16,
                ),
                8.verticalSpace,
                DriverPaymentScreenDriverSection(dropdownKey: _dropdownKey),
                32.verticalSpace,
                const DriverPaymentScreenDivider(),
                32.verticalSpace,
                const DriverPaymentScreenCostSection(),
                20.verticalSpace,
                const DriverPaymentScreenBalanceSection(),
                32.verticalSpace,
                const PaymentMethodChips(),
                32.verticalSpace,
                const DriverPaymentScreenDivider(),
                16.verticalSpace,
                Text(AppStrings.note.tr(), style: AppTextStyle.poppinsMedium16),
                8.verticalSpace,
                TextFormField(
                  controller: _noteController,
                  minLines: _noteLines,
                  maxLines: _noteLines,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.start,
                  onChanged: ref
                      .read(driversPaymentControllerProvider.notifier)
                      .setNote,
                  decoration: InputDecoration(
                    hintText: DriverPaymentStrings.noteHint.tr(),
                  ),
                ),
                50.verticalSpace,
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 25.h),
                    child: DriverPaymentScreenSubmitButton(
                      dropdownKey: _dropdownKey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
