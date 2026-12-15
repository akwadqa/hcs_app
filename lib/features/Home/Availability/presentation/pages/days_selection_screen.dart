import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/days_selctions_chips.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Registered route that no navigation reaches (kept compiling).
@RoutePage()
class DaysSelectionScreen extends ConsumerStatefulWidget {
  const DaysSelectionScreen({super.key});

  @override
  ConsumerState<DaysSelectionScreen> createState() =>
      _DaysSelectionScreenState();
}

class _DaysSelectionScreenState extends ConsumerState<DaysSelectionScreen> {
  @override
  void initState() {
    super.initState();
    Future(
      () => ref
          .read(availabilityControllerProvider.notifier)
          .calculateVisitDates(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(hasBackArrow: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 32.h),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(AppStrings.chooseDays),
                style: AppTextStyle.poppinsMedium16,
              ),
              16.verticalSpace,
              const DaysSelectionChips(),
              const _DaysSelectionScreenVisitDates(),
              30.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: const _DaysSelectionScreenButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DaysSelectionScreenVisitDates extends ConsumerWidget {
  const _DaysSelectionScreenVisitDates();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstVisitDate = ref.watch(
      availabilityControllerProvider.select((s) => s.firstVisitDate),
    );
    final lastVisitDate = ref.watch(
      availabilityControllerProvider.select((s) => s.lastVisitDate),
    );
    if (firstVisitDate.isEmpty || lastVisitDate.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        30.verticalSpace,
        _ReadOnlyDateField(
          label: context.tr(AppStrings.firstVisitDate),
          value: firstVisitDate,
        ),
        24.verticalSpace,
        _ReadOnlyDateField(
          label: context.tr(AppStrings.toDate),
          value: lastVisitDate,
        ),
      ],
    );
  }
}

class _ReadOnlyDateField extends StatelessWidget {
  const _ReadOnlyDateField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyle.poppinsMedium16),
        8.verticalSpace,
        TextFormField(
          key: ValueKey(value),
          initialValue: value,
          enabled: false,
          decoration: InputDecoration(
            fillColor: AppColors.unSelectedGrey,
            filled: true,
            hintStyle: AppTextStyle.instrumentSansRegular14.copyWith(
              color: AppColors.greyText,
            ),
          ),
        ),
      ],
    );
  }
}

class _DaysSelectionScreenButton extends ConsumerWidget {
  const _DaysSelectionScreenButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noDaysSelected = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedDays.isEmpty),
    );
    return CustomButton(
      title: tr(context: context, AppStrings.checkAvailability),
      onPressed: noDaysSelected
          ? null
          : () => context.pushRoute(EmployeesRoute()),
    );
  }
}
