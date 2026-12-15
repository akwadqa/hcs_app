import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// "Are cleaning supplies available?" checkbox.
class AreCleaningSuppliesAvailable extends ConsumerWidget {
  const AreCleaningSuppliesAvailable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final withCleaningSupplies = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.withCleaningSupplies,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Checkbox.adaptive(
              value: withCleaningSupplies,
              onChanged: (value) {
                if (value == null) return;
                ref
                    .read(driversPaymentControllerProvider.notifier)
                    .withCleaningSupplies(value);
              },
            ),
            Text(
              AppStrings.areCleaningSuppliesAvaliable.tr(),
              style: AppTextStyle.poppinsMedium16,
            ),
          ],
        ),
        16.verticalSpace,
      ],
    );
  }
}
