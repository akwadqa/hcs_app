import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/data/models/drivers_model.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/utils/driver_payment_strings.dart';
import 'package:hcs/src/shared_widgets/fade_circle_loading_indicator.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class PaginatedDriverDropdown extends ConsumerStatefulWidget {
  final bool enabled;
  final ValueChanged<Driver?>? onChanged;

  const PaginatedDriverDropdown({
    super.key,
    this.enabled = true,
    this.onChanged,
  });

  @override
  ConsumerState<PaginatedDriverDropdown> createState() =>
      PaginatedDriverDropdownState();
}

class PaginatedDriverDropdownState
    extends ConsumerState<PaginatedDriverDropdown> {
  static const double _loadMoreThreshold = 100;
  static const Duration _loadMoreDebounce = Duration(milliseconds: 500);
  static const double _overlayGap = 5;
  static const double _overlayElevation = 4;
  static const double _radius = 8;
  static const double _searchPadding = 8.0;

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

  void _onScroll() {
    final hasMore =
        ref.read(driversPaymentControllerProvider).currentDriversPage != null;

    if (_scrollController.position.pixels >
            _scrollController.position.maxScrollExtent - _loadMoreThreshold &&
        hasMore) {
      _loadMoreTimer?.cancel();
      _loadMoreTimer = Timer(_loadMoreDebounce, () {
        ref.read(driversPaymentControllerProvider.notifier).onLoadMoreDrivers();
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
            final driverState = ref.watch(driversPaymentControllerProvider);
            final filteredItems =
                (driverState.drivers.value ?? const <Driver>[])
                    .where(
                      (driver) =>
                          driver.fullName.toLowerCase().contains(_searchTerm),
                    )
                    .toList();

            return Positioned(
              width: _targetWidth,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, _targetHeight + _overlayGap),
                child: Material(
                  elevation: _overlayElevation,
                  borderRadius: BorderRadius.circular(_radius),
                  child: SizedBox(
                    height: 300.h,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(_searchPadding),
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: DriverPaymentStrings.searchDrivers.tr(),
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
                                filteredItems.length +
                                (driverState.currentDriversPage != null
                                    ? 1
                                    : 0),
                            itemBuilder: (_, index) {
                              if (index >= filteredItems.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(_searchPadding),
                                  child: Center(
                                    child: FadeCircleLoadingIndicator(),
                                  ),
                                );
                              }
                              final driver = filteredItems[index];
                              return ListTile(
                                title: Text(driver.fullName),
                                onTap: widget.enabled
                                    ? () {
                                        _selectItem(driver);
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

  void _selectItem(Driver d) {
    ref.read(driversPaymentControllerProvider.notifier).selectDriver(d);
    widget.onChanged?.call(d);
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
    final selectedDriver = ref.watch(
      driversPaymentControllerProvider.select((state) => state.selectedDriver),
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
                selectedDriver?.fullName ??
                DriverPaymentStrings.selectDriver.tr(),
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
                  selectedDriver?.fullName ?? '',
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
