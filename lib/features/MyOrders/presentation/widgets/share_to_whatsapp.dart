import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/features/MyOrders/presentation/utils/order_share_message.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shares an order (or one visit when [appointment] is given) to WhatsApp.
class ShareToWhatsApp extends StatelessWidget {
  final String serviceOrderId;
  final OrderDetails? orderDetails;
  final Appointment? appointment;

  const ShareToWhatsApp({
    super.key,
    required this.serviceOrderId,
    required this.orderDetails,
    this.appointment,
  });

  static const String _whatsAppSchemeUrl = 'whatsapp://send?text=';
  static const String _whatsAppWebUrl = 'https://wa.me/?text=';
  static const double _iconSize = 20;

  Future<void> shareToWhatsApp() async {
    final message = Uri.encodeComponent(
      OrderShareMessage.build(
        serviceOrderId: serviceOrderId,
        orderDetails: orderDetails,
        appointment: appointment,
      ),
    );

    // Try the WhatsApp app first, then fall back to the web link.
    if (await _launch(Uri.parse('$_whatsAppSchemeUrl$message'))) return;
    await _launch(Uri.parse('$_whatsAppWebUrl$message'));
  }

  Future<bool> _launch(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: shareToWhatsApp,
      icon: Icon(Icons.share, size: _iconSize.sp, color: AppColors.blueText),
    );
  }
}
