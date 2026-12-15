import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Availability/presentation/utils/availability_strings.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/date_selection_widget.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/packages_dropdown.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/service_type_widget.dart';
import 'package:hcs/features/Home/Availability/presentation/widgets/shift_type_chips.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/shared_widgets/app_error_widget.dart';
import 'package:hcs/src/shared_widgets/custom_appbar.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Registered route that no navigation reaches (kept compiling).
@RoutePage()
class ServiceConfigurationScreen extends ConsumerStatefulWidget {
  const ServiceConfigurationScreen({super.key});

  @override
  ConsumerState<ServiceConfigurationScreen> createState() =>
      _ServiceConfigurationScreenState();
}

class _ServiceConfigurationScreenState
    extends ConsumerState<ServiceConfigurationScreen> {
  static const String _apiDateFormat = 'yyyy-MM-dd';
  static const String _companyPackageId = 'Company';

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    Future(
      () => ref.read(availabilityControllerProvider.notifier).fetchPackages(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final packagesRequest = ref.watch(
      availabilityControllerProvider.select((s) => s.packagesRequest),
    );
    return Scaffold(
      appBar: CustomAppbar(hasBackArrow: true),
      body: packagesRequest.when(
        data: (_) => _buildContent(),
        loading: () => const Center(child: FadeCircleLoadingIndicator()),
        error: (_, _) => AppErrorWidget(
          onTap: () =>
              ref.read(availabilityControllerProvider.notifier).fetchPackages(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const ServiceTypeMenu(),
              24.verticalSpace,
              Consumer(
                builder: (context, ref, child) {
                  final packages = ref.watch(
                    availabilityControllerProvider.select((s) => s.packages),
                  );
                  final selectedPackage = ref.watch(
                    availabilityControllerProvider.select(
                      (s) => s.selectedPackage,
                    ),
                  );
                  final selectedServiceType = ref.watch(
                    availabilityControllerProvider.select(
                      (s) => s.selectedServiceType,
                    ),
                  );
                  // drop "Company" and duplicate ids
                  final filteredUnique = {
                    for (final p in packages.where(
                      (p) => p.id != _companyPackageId,
                    ))
                      p.id: p,
                  }.values.toList();
                  final selectedInList =
                      selectedPackage != null &&
                      filteredUnique.any((p) => p.id == selectedPackage.id);
                  final PackagesData? effectiveSelected = selectedInList
                      ? selectedPackage
                      : filteredUnique.firstOrNull;

                  if (ServiceType.fromApiValue(selectedServiceType ?? '') !=
                      ServiceType.packages) {
                    return const SizedBox.shrink();
                  }
                  return Column(
                    children: [
                      PackagesDropdown(
                        items: filteredUnique,
                        selectedPackage: effectiveSelected,
                        onSelected: (package) => ref
                            .read(availabilityControllerProvider.notifier)
                            .selectPackage(package),
                      ),
                      24.verticalSpace,
                    ],
                  );
                },
              ),
              const ShiftTypeChips(),
              24.verticalSpace,
              Row(
                children: [
                  Consumer(
                    builder: (context, ref, _) {
                      final isPartTime = ref.watch(
                        availabilityControllerProvider.select(
                          (s) => s.isPartTime,
                        ),
                      );
                      return Checkbox(
                        value: isPartTime,
                        onChanged: (value) => ref
                            .read(availabilityControllerProvider.notifier)
                            .changePartTime(value ?? false),
                      );
                    },
                  ),
                  Text(
                    AvailabilityStrings.isPartTime.tr(),
                    style: AppTextStyle.poppinsRegular14,
                  ),
                ],
              ),
              24.verticalSpace,
              Consumer(
                builder: (context, ref, child) {
                  final selectedDate = ref.watch(
                    availabilityControllerProvider.select(
                      (s) => s.selectedDate,
                    ),
                  );
                  return DateFormField(
                    initialDate: DateFormat(
                      _apiDateFormat,
                    ).tryParse(selectedDate),
                    onDateSelected: (date) => ref
                        .read(availabilityControllerProvider.notifier)
                        .selectDate(DateFormat(_apiDateFormat).format(date)),
                  );
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 22.w),
                child: Consumer(
                  builder: (context, ref, child) {
                    final selectedPackage = ref.watch(
                      availabilityControllerProvider.select(
                        (s) => s.selectedPackage,
                      ),
                    );
                    final isPackages = ref.watch(
                      availabilityControllerProvider.select(
                        (s) =>
                            ServiceType.fromApiValue(
                              s.selectedServiceType ?? '',
                            ) ==
                            ServiceType.packages,
                      ),
                    );
                    return CustomButton(
                      title: tr(
                        context: context,
                        isPackages
                            ? AppStrings.next
                            : AppStrings.checkAvailability,
                      ),
                      onPressed: selectedPackage == null
                          ? null
                          : () {
                              selectedPackage.id !=
                                      ServiceType.packages.apiValue
                                  ? context.pushRoute(EmployeesRoute())
                                  : context.pushRoute(
                                      const DaysSelectionRoute(),
                                    );
                              _formKey.currentState?.validate();
                            },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
