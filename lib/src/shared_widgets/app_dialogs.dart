import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/src/extenssions/int_extenssion.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_button_widget.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';
import 'package:hcs/src/utils/app_alert.dart';
import 'package:url_launcher/url_launcher.dart';

/// App-wide dialogs. Prefer these over inline `showDialog` calls.
abstract class AppDialogs {
  static const String _storeFallbackUrl =
      'https://play.google.com/store/apps/details?id=qa.app.hcs';
  static const double _resultIconSize = 24;
  static const double _actionButtonHeight = 45;
  static const double _actionButtonRadius = 10;

  static Future<void> loading(
    BuildContext context, {
    bool dismissible = false,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: dismissible,
      useRootNavigator: true,
      builder: (_) => const Center(child: _LoadingIndicator()),
    );
  }

  static void close(BuildContext context) {
    final navigator = Navigator.of(context, rootNavigator: true);
    if (navigator.canPop()) navigator.pop();
  }

  static Future<void> success(
    BuildContext context, {
    required String title,
    String? message,
    Widget? child,
    String? okText,
    bool dismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: dismissible,
      builder: (_) => _ResultDialog(
        icon: const Icon(
          Icons.check_circle,
          color: AppColors.materialGreen,
          size: _resultIconSize,
        ),
        title: title,
        message: message,
        okText: okText ?? AppStrings.ok.tr(),
        child: child,
      ),
    );
  }

  static Future<void> error(
    BuildContext context, {
    required String title,
    String? message,
    Widget? child,
    String? okText,
    bool dismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: dismissible,
      builder: (_) => _ResultDialog(
        icon: const Icon(
          Icons.cancel,
          color: AppColors.materialRed,
          size: _resultIconSize,
        ),
        title: title,
        message: message,
        okText: okText ?? AppStrings.ok.tr(),
        child: child,
      ),
    );
  }

  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    String? message,
    Widget? child,
    String? cancelText,
    String? confirmText,
    bool destructive = false,
    bool dismissible = true,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: dismissible,
      builder: (_) => _ConfirmDialog(
        title: title,
        message: message,
        cancelText: cancelText ?? AppStrings.cancel.tr(),
        confirmText: confirmText ?? AppStrings.confirm.tr(),
        destructive: destructive,
        child: child,
      ),
    );
    return result ?? false;
  }

  /// Plain alert with a title, a message and an OK button.
  static Future<void> notice(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppStrings.ok.tr()),
          ),
        ],
      ),
    );
  }

  /// Result dialog with an illustration (e.g. an SVG asset) above a centered
  /// message. Used after submitting or cancelling an order.
  static Future<void> status(
    BuildContext context, {
    required Widget icon,
    required String message,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: icon,
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: AppTextStyle.poppinsMedium20,
        ),
      ),
    );
  }

  static Future<void> showUpdateDialog(
    BuildContext context,
    String title,
    String message,
    String? url,
    bool isRequired,
  ) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: !isRequired,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            title.tr(),
            style: AppTextStyle.poppinsSemiBold22.copyWith(
              color: AppColors.black,
            ),
          ),
          content: Text(
            message.tr(),
            style: AppTextStyle.poppinsRegular16.copyWith(
              height: 1.5,
              color: AppColors.black.withValues(alpha: 0.8),
            ),
          ),
          actionsPadding: const EdgeInsets.only(bottom: 8, right: 8, left: 8),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            Row(
              children: [
                if (!isRequired)
                  Expanded(
                    child: CustomButtonWidget(
                      text: AppStrings.later,
                      backgroundColor: AppColors.transparent,
                      color: AppColors.black900,
                      isFiled: false,
                      height: _actionButtonHeight,
                      radius: _actionButtonRadius,
                      width: double.infinity,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButtonWidget(
                    text: AppStrings.update,
                    backgroundColor: AppColors.primary,
                    color: AppColors.offWhite,
                    isFiled: true,
                    height: _actionButtonHeight,
                    width: double.infinity / 2,
                    radius: _actionButtonRadius,
                    onTap: () => _openStore(context, url),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> _openStore(BuildContext context, String? url) async {
    final uri = Uri.parse(url ?? _storeFallbackUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.couldNotOpenLink.tr())),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) {
    final background =
        Theme.of(context).dialogTheme.backgroundColor ?? AppColors.white;
    return Material(
      color: AppColors.black38,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const SizedBox(
            width: 48,
            height: 48,
            child: MailPulseAnimation(),
          ),
        ),
      ),
    );
  }
}

class _DialogBody extends StatelessWidget {
  const _DialogBody({this.message, this.child});

  final String? message;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    final child = this.child;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message != null)
          Text(
            message,
            style: AppTextStyle.poppinsRegular16.copyWith(
              color: AppColors.unSelectedText,
            ),
          ),
        if (message != null && child != null) const SizedBox(height: 12),
        ?child,
      ],
    );
  }
}

class _ResultDialog extends StatelessWidget {
  const _ResultDialog({
    required this.icon,
    required this.title,
    required this.okText,
    this.message,
    this.child,
  });

  final Widget icon;
  final String title;
  final String? message;
  final Widget? child;
  final String okText;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      actionsPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      title: Row(
        children: [
          icon,
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.poppinsMedium16.copyWith(
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
      content: _DialogBody(message: message, child: child),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(okText),
        ),
      ],
    );
  }
}

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({
    required this.title,
    required this.cancelText,
    required this.confirmText,
    required this.destructive,
    this.message,
    this.child,
  });

  final String title;
  final String? message;
  final Widget? child;
  final String cancelText;
  final String confirmText;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      actionsPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      title: Text(
        title,
        style: AppTextStyle.poppinsMedium16.copyWith(color: AppColors.black),
      ),
      content: _DialogBody(message: message, child: child),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancelText),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(backgroundColor: AppColors.materialRed)
              : null,
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmText),
        ),
      ],
    );
  }
}

Future<void> showCustomDialog({
  required BuildContext context,
  required Widget title,
  Widget? icon,
  bool? withDismiss,
}) {
  return showDialog(
    context: context,
    barrierDismissible: withDismiss ?? true,
    builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300, maxHeight: 400),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 50),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [icon ?? const SizedBox(), 28.verticalSpace, title],
          ),
        ),
      ),
    ),
  );
}

Future<void> showAutoClosingDialog(BuildContext context, String message) async {
  const autoCloseDelay = Duration(seconds: 3);
  final timer = Timer(autoCloseDelay, () {
    if (context.mounted) Navigator.of(context).pop();
  });

  await showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        message,
        style: AppTextStyle.poppinsRegular16.copyWith(color: AppColors.black),
      ).centered(),
      icon: const Icon(Icons.error, color: AppColors.darkRed, size: 50),
      actions: [
        TextButton(
          onPressed: () {
            if (timer.isActive) timer.cancel();
            Navigator.of(dialogContext).pop();
          },
          child: Text(
            AppStrings.ok.tr(),
            style: AppTextStyle.poppinsSemiBold16.copyWith(
              color: AppColors.black,
            ),
          ).centered(),
        ),
      ],
    ),
  );
  if (timer.isActive) timer.cancel();
}

Dialog showYesNowChoicesDialog(
  BuildContext context, {
  required String title,
  required String dsc,
  required VoidCallback yesButton,
  VoidCallback? noButton,
}) {
  return Dialog(
    insetPadding: const EdgeInsets.symmetric(horizontal: 20),
    backgroundColor: AppColors.white.withValues(alpha: 0.8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        40.verticalSpace,
        Text(
          title.tr(),
          style: AppTextStyle.poppinsBold18.copyWith(color: AppColors.black),
        ).centered(),
        40.verticalSpace,
        Text(
          dsc.tr(),
          style: AppTextStyle.poppinsMedium14.copyWith(
            color: AppColors.grey600,
          ),
        ).centered(),
        40.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: CustomButtonWidget(
                text: AppStrings.yes,
                onTap: yesButton,
                backgroundColor: AppColors.blackText,
                isFiled: true,
                height: AppDialogs._actionButtonHeight,
                radius: 12,
                width: MediaQuery.sizeOf(context).width,
              ),
            ),
            20.horizontalSpace,
            Flexible(
              child: CustomButtonWidget(
                text: AppStrings.no,
                onTap: noButton ?? () => Navigator.pop(context),
                color: AppColors.blackText,
                isFiled: false,
                height: AppDialogs._actionButtonHeight,
                radius: 12,
                width: MediaQuery.sizeOf(context).width,
              ),
            ),
          ],
        ),
      ],
    ).symmetricPadding(horizontal: 20, vertical: 25),
  );
}

Future<void> showErrorDialog(BuildContext context, String message) {
  return showCustomDialog(
    context: context,
    title: Text(message),
    icon: const Icon(Icons.error, color: AppColors.darkRed, size: 50),
  );
}

Future<void> showAboutInfoDialog(
  BuildContext context,
  String message, {
  IconData? icon,
  Color? iconColor,
  bool? withDismiss,
}) {
  return showCustomDialog(
    withDismiss: withDismiss,
    context: context,
    title: Text(message),
    icon: Icon(
      icon ?? Icons.info,
      color: iconColor ?? AppColors.primary,
      size: 50,
    ),
  );
}
