import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';
import 'package:url_launcher/url_launcher.dart';

/// Location card that opens [lcoationUrl] in the maps app.
class MapPreviewCard extends StatelessWidget {
  final String lcoationUrl;
  final String locationName;

  const MapPreviewCard({
    super.key,
    required this.lcoationUrl,
    required this.locationName,
  });

  Future<void> _openMap() async {
    final url = Uri.tryParse(lcoationUrl);
    if (url == null || !await canLaunchUrl(url)) return;
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Nothing to open the link with.
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openMap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Padding(
            padding: const EdgeInsetsGeometry.all(10),
            child: Row(
              children: [
                Icon(
                  Icons.location_pin,
                  size: 20.sp,
                  color: AppColors.materialRed,
                ),
                SizedBox(width: 5.w),
                Expanded(
                  child: Text(
                    locationName,
                    style: AppTextStyle.poppinsRegular12.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
