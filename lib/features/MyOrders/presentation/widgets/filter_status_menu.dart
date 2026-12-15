import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/MyOrders/presentation/widgets/my_orders/my_orders_filter_panel.dart';
import 'package:hcs/src/theme/app_colors.dart';

const _barrierOpacity = 0.2;
const _blurSigma = 3.0;
const _transitionDuration = Duration(milliseconds: 250);
const _panelTopOffset = kToolbarHeight + 80;
const _panelEndOffset = 20.0;
const _slideBeginOffset = Offset(0, -0.1);

/// Opens the status / shift filter menu of the My Orders screen. Applying it
/// refreshes the tab at [tabIndex].
Future<void> showOrderFilterMenu(
  BuildContext context,
  WidgetRef ref,
  int tabIndex,
) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: '',
    barrierColor: AppColors.black.withValues(alpha: _barrierOpacity),
    transitionDuration: _transitionDuration,
    pageBuilder: (_, _, _) => const SizedBox.shrink(),
    transitionBuilder: (context, animation, secondary, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );

      return Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: _blurSigma * animation.value,
                  sigmaY: _blurSigma * animation.value,
                ),
                child: Container(color: AppColors.black12),
              ),
            ),
          ),
          Positioned(
            top: _panelTopOffset,
            right: _panelEndOffset,
            child: FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: _slideBeginOffset,
                  end: Offset.zero,
                ).animate(curved),
                child: MyOrdersFilterPanel(tabIndex: tabIndex),
              ),
            ),
          ),
        ],
      );
    },
  );
}
