import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/features/Home/Customer/presentation/utils/customer_strings.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class PaginatedCustomerDropdown extends ConsumerStatefulWidget {
  final bool enabled;
  final ValueChanged<Customers?>? onChanged;

  const PaginatedCustomerDropdown({
    super.key,
    this.enabled = true,
    this.onChanged,
  });

  @override
  ConsumerState<PaginatedCustomerDropdown> createState() =>
      PaginatedCustomerDropdownState();
}

class PaginatedCustomerDropdownState
    extends ConsumerState<PaginatedCustomerDropdown> {
  static const double _loadMoreThreshold = 100;
  static const Duration _loadMoreDebounce = Duration(milliseconds: 500);
  static const double _overlayGap = 5;
  static const double _radius = 8;
  static const double _elevation = 4;
  static const double _padding = 8;

  Timer? _loadMoreTimer;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlay;
  late ScrollController _scrollController;
  late TextEditingController _searchController;
  String _searchTerm = '';
  late double _targetWidth;
  late double _targetHeight;

  void closeOverlay() {
    _closeOverlay();
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _searchController = TextEditingController()..addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _initOverlay());
  }

  @override
  void dispose() {
    _loadMoreTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _closeOverlay();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() => _searchTerm = _searchController.text.toLowerCase());
    _overlay?.markNeedsBuild();
  }

  void _initOverlay() {
    if (mounted) _openOverlay();
  }

  void _onScroll() {
    final hasMore =
        ref.read(customerControllerProvider).currentCustomersPage != null;

    if (_scrollController.position.pixels >
            _scrollController.position.maxScrollExtent - _loadMoreThreshold &&
        hasMore) {
      _loadMoreTimer?.cancel();
      _loadMoreTimer = Timer(_loadMoreDebounce, () {
        ref.read(customerControllerProvider.notifier).onLoadMoreCostumers();
      });
    }
  }

  void _openOverlay() {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null || !mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openOverlay();
      });
      return;
    }

    _targetWidth = renderBox.size.width;
    _targetHeight = renderBox.size.height;

    final overlay = OverlayEntry(
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final customers =
                ref.watch(
                  customerControllerProvider.select((s) => s.customers.value),
                ) ??
                [];
            final hasMore = ref.watch(
              customerControllerProvider.select(
                (s) => s.currentCustomersPage != null,
              ),
            );
            final filteredItems = customers
                .where(
                  (cust) =>
                      cust.customerName.toLowerCase().contains(_searchTerm),
                )
                .toList();

            return Positioned(
              width: _targetWidth,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, _targetHeight + _overlayGap),
                child: Material(
                  elevation: _elevation,
                  borderRadius: BorderRadius.circular(_radius),
                  child: SizedBox(
                    height: 300.h,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(_padding),
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: CustomerStrings.searchCustomersHint
                                  .tr(),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(_radius),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            controller: _scrollController,
                            itemCount:
                                filteredItems.length + (hasMore ? 1 : 0),
                            itemBuilder: (_, index) {
                              if (index >= filteredItems.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(_padding),
                                  child: Center(
                                    child: FadeCircleLoadingIndicator(),
                                  ),
                                );
                              }
                              final cust = filteredItems[index];
                              return ListTile(
                                title: Text(cust.customerName),
                                onTap: widget.enabled
                                    ? () {
                                        _selectItem(cust);
                                        _closeOverlay();
                                      }
                                    : null,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
    _overlay = overlay;
    Overlay.of(context).insert(overlay);
  }

  void _selectItem(Customers c) {
    ref.read(customerControllerProvider.notifier).toggleCustomer(c);
    widget.onChanged?.call(c);
  }

  void _closeOverlay() {
    _overlay?.remove();
    _overlay = null;
    if (mounted) {
      _searchController.clear();
      _searchTerm = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedCustomer = ref.watch(
      customerControllerProvider.select((state) => state.selectedCustomer),
    );

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: widget.enabled
            ? () {
                if (_overlay == null) {
                  _openOverlay();
                } else {
                  _closeOverlay();
                }
              }
            : null,
        child: InputDecorator(
          decoration: InputDecoration(
            hintText:
                selectedCustomer?.customerName ??
                CustomerStrings.selectCustomer.tr(),
            isDense: true,
            enabled: widget.enabled,
            filled: true,
            fillColor: widget.enabled
                ? AppColors.white
                : AppColors.unSelectedGrey,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(_radius),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  selectedCustomer?.customerName ?? '',
                  style: AppTextStyle.instrumentSansRegular14,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                _overlay == null ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                color: AppColors.blackText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
