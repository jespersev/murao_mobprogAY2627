import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'adaptive_image.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = "",
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CARD_BACKGROUND,
      padding: EdgeInsets.all(15.r),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundColor: FB_SECONDARY,
            child: ClipOval(child: SizedBox.expand(child: imageUrl.trim().isEmpty
                ? Center(child: IconTheme(data: const IconThemeData(color: FB_PRIMARY, size: 24), child: icon ?? const Icon(Icons.person)))
                : AdaptiveImage(source: imageUrl, avatar: true))),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16.sp,
                  color: TEXT_PRIMARY,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 4.h),
                CustomText(text: post, fontSize: 13.sp, color: TEXT_PRIMARY),
                SizedBox(height: 3.h),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: TEXT_SECONDARY,
                  fontStyle: FontStyle.normal,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: TEXT_SECONDARY),
        ],
      ),
    );
  }
}
