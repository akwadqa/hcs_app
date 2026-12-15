import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Availability/presentation/controllers/availability_controller.dart';
import 'package:hcs/features/Home/Customer/data/models/add_cutomer_mdoel.dart';
import 'package:hcs/features/Home/Customer/data/models/customer_area.dart';
import 'package:hcs/features/Home/Customer/data/models/customer_type.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/utils/customer_strings.dart';
import 'package:hcs/features/Home/Customer/presentation/widgets/drop_down_textfield.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/manager/validator.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';
import 'package:hcs/src/shared_widgets/rich_text.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class AddCustomerDialog extends ConsumerStatefulWidget {
  const AddCustomerDialog({super.key});

  @override
  ConsumerState<AddCustomerDialog> createState() => _AddCustomerDialogState();
}

class _AddCustomerDialogState extends ConsumerState<AddCustomerDialog> {
  static const int _locationLines = 4;

  final _formKey = GlobalKey<FormState>();
  CustomerType _customerType = CustomerType.individual;
  CustomerArea? _customerArea = CustomerArea.doha;
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerQID = TextEditingController();
  final TextEditingController _controllerPhone = TextEditingController();
  final TextEditingController _controllerZone = TextEditingController();
  final TextEditingController _controllerLocation = TextEditingController();

  @override
  void dispose() {
    _controllerName.dispose();
    _controllerQID.dispose();
    _controllerPhone.dispose();
    _controllerZone.dispose();
    _controllerLocation.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref
        .read(customerControllerProvider.notifier)
        .addCustomer(
          AddCustomerParams(
            customerType: _customerType,
            customerName: _controllerName.text,
            customerQid: _controllerQID.text,
            customerPhone: _controllerPhone.text,
            customerArea: _customerArea,
            customerZone: _controllerZone.text,
            customerLocation: _controllerLocation.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(customerControllerProvider.select((s) => s.addCustomer), (
      previous,
      next,
    ) {
      final finished = (previous?.isLoading ?? false) && next is AsyncData;
      if (finished) Navigator.of(context).pop();
    });

    final selectedServiceType = ref.watch(
      availabilityControllerProvider.select((s) => s.selectedServiceType),
    );
    if (selectedServiceType == ServiceType.onCall.apiValue ||
        selectedServiceType == ServiceType.overtime.apiValue) {
      _customerType = CustomerType.onCall;
    }
    final isPackages = selectedServiceType == ServiceType.packages.apiValue;
    final isSaving = ref.watch(
      customerControllerProvider.select((s) => s.addCustomer.isLoading),
    );

    return AlertDialog(
      backgroundColor: AppColors.dialogColor,
      contentPadding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 18.h),
      title: const _AddCustomerDialogTitle(),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StarredText(CustomerStrings.customerType.tr()),
              8.verticalSpace,
              DropDownField(
                items: CustomerType.values.map((t) => t.apiValue).toList(),
                itemLabel: (apiValue) => CustomerType.values
                    .firstWhere((t) => t.apiValue == apiValue)
                    .labelKey
                    .tr(),
                value: _customerType.apiValue,
                onChanged: (apiValue) {
                  _customerType = CustomerType.values.firstWhere(
                    (t) => t.apiValue == apiValue,
                    orElse: () => _customerType,
                  );
                },
              ),
              24.verticalSpace,
              StarredText(CustomerStrings.customerName.tr()),
              8.verticalSpace,
              TextFormField(
                controller: _controllerName,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hintText: CustomerStrings.nameHint.tr(),
                ),
                validator: (name) =>
                    Validator.validateCustomerName(name, context),
              ),
              24.verticalSpace,
              StarredText(
                CustomerStrings.customerQid.tr(),
                withStar: isPackages,
              ),
              8.verticalSpace,
              TextFormField(
                controller: _controllerQID,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: CustomerStrings.qidHint.tr(),
                ),
                validator: isPackages
                    ? (qatarId) => Validator.validateQatarId(qatarId, context)
                    : null,
              ),
              24.verticalSpace,
              StarredText(CustomerStrings.phoneNumber.tr()),
              8.verticalSpace,
              TextFormField(
                controller: _controllerPhone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: CustomerStrings.phoneHint.tr(),
                ),
                validator: (phoneNumber) =>
                    Validator.validateQatarPhone(phoneNumber, context),
              ),
              24.verticalSpace,
              StarredText(CustomerStrings.area.tr(), withStar: false),
              8.verticalSpace,
              DropDownField(
                items: CustomerArea.values.map((a) => a.apiValue).toList(),
                value: CustomerArea.doha.apiValue,
                onChanged: (apiValue) {
                  _customerArea = CustomerArea.fromApiValue(apiValue);
                },
              ),
              24.verticalSpace,
              StarredText(CustomerStrings.zone.tr(), withStar: false),
              8.verticalSpace,
              TextFormField(
                controller: _controllerZone,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hintText: CustomerStrings.zoneHint.tr(),
                ),
              ),
              24.verticalSpace,
              StarredText(CustomerStrings.location.tr(), withStar: false),
              8.verticalSpace,
              TextFormField(
                keyboardType: TextInputType.streetAddress,
                minLines: _locationLines,
                maxLines: _locationLines,
                controller: _controllerLocation,
                decoration: InputDecoration(
                  hintText: CustomerStrings.locationHint.tr(),
                ),
              ),
              24.verticalSpace,
            ],
          ),
        ),
      ),
      actions: [
        CustomButton(
          title: AppStrings.save.tr(),
          onPressed: isSaving ? null : _submit,
        ),
      ],
    );
  }
}

class _AddCustomerDialogTitle extends StatelessWidget {
  const _AddCustomerDialogTitle();

  static const double _closeSize = 30;
  static const double _closeIconSize = 12;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(width: _closeSize, height: _closeSize),
        Text(
          CustomerStrings.newCustomer.tr(),
          style: AppTextStyle.poppinsRegular16.copyWith(
            color: AppColors.blueText,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: _closeSize,
            height: _closeSize,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
            ),
            child: Transform.rotate(
              angle: math.pi / 4,
              child: const Icon(
                Icons.add,
                color: AppColors.blackText,
                size: _closeIconSize,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
