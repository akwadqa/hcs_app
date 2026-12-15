import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class ServicePickerCard extends StatefulWidget {
  final List<ServiceItemModel> services;
  final ServiceItemModel? selected;
  final ValueChanged<ServiceItemModel?> onChanged;
  final VoidCallback? onRemove;

  const ServicePickerCard({
    super.key,
    required this.services,
    required this.selected,
    required this.onChanged,
    this.onRemove,
  });

  @override
  State<ServicePickerCard> createState() => _ServicePickerCardState();
}

class _ServicePickerCardState extends State<ServicePickerCard> {
  static const double _shadowAlpha = .05;
  static const double _shadowBlur = 6;
  static const double _removeIconSize = 18;
  static const double _scrollbarThickness = 5;
  static const double _scrollbarRadius = 4;

  bool _open = false;
  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  List<ServiceItemModel> get _filtered {
    final query = _searchCtrl.text.trim().toLowerCase();
    if (query.isEmpty) return widget.services;
    return widget.services
        .where(
          (s) =>
              s.itemName.toLowerCase().contains(query) ||
              s.itemCode.toLowerCase().contains(query),
        )
        .toList();
  }

  void _select(ServiceItemModel service) {
    widget.onChanged(service);
    _searchCtrl.text = service.itemName;
    setState(() => _open = false);
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final filtered = _filtered;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          height: 52.h,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onTap: () => setState(() => _open = true),
                  onChanged: (_) => setState(() => _open = true),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText:
                        selected?.itemName ??
                        DeepCleanStrings.searchService.tr(),
                    hintStyle: AppTextStyle.instrumentSansRegular14.copyWith(
                      color: selected == null
                          ? AppColors.grey600
                          : AppColors.black,
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  _open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                ),
                onPressed: () => setState(() => _open = !_open),
              ),
              if (widget.onRemove != null)
                IconButton(
                  icon: const Icon(Icons.close, size: _removeIconSize),
                  color: AppColors.materialGrey,
                  onPressed: widget.onRemove,
                ),
            ],
          ),
        ),
        if (_open) ...[
          8.verticalSpace,
          Container(
            constraints: BoxConstraints(maxHeight: 240.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: _shadowAlpha),
                  blurRadius: _shadowBlur,
                ),
              ],
            ),
            child: filtered.isEmpty
                ? Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Text(DeepCleanStrings.noResults.tr()),
                  )
                : Scrollbar(
                    controller: _scrollCtrl,
                    thumbVisibility: true,
                    trackVisibility: true,
                    interactive: true,
                    thickness: _scrollbarThickness,
                    radius: const Radius.circular(_scrollbarRadius),
                    child: ListView.separated(
                      controller: _scrollCtrl,
                      padding: EdgeInsets.only(
                        top: 4.h,
                        bottom: 4.h,
                        left: 0,
                        right: 8.w,
                      ),
                      shrinkWrap: true,
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                        color: AppColors.deepCleanGrey200,
                      ),
                      itemBuilder: (context, i) {
                        final service = filtered[i];
                        return _ServicePickerCardOption(
                          service: service,
                          isSelected: selected?.itemCode == service.itemCode,
                          onTap: () => _select(service),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ],
    );
  }
}

class _ServicePickerCardOption extends StatelessWidget {
  const _ServicePickerCardOption({
    required this.service,
    required this.isSelected,
    required this.onTap,
  });

  static const double _selectedAlpha = .06;

  final ServiceItemModel service;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: isSelected
            ? AppColors.primary.withValues(alpha: _selectedAlpha)
            : null,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(service.itemName, style: AppTextStyle.poppinsSemiBold14),
            2.verticalSpace,
            Text(
              service.itemCode,
              style: AppTextStyle.poppinsRegular12.copyWith(
                color: AppColors.grey600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
