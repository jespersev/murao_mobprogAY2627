import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = "",
    this.icon,
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.numOfLikes = 0,
    this.detailContent = '',
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;
  final String profileImageUrl;
  final bool atProfile;
  final String date;
  final int numOfLikes;
  final String detailContent;

  @override
  Widget build(BuildContext context) {
    final avatarUrl = atProfile ? imageUrl : profileImageUrl;
    return Container(
      color: CARD_BACKGROUND,
      padding: EdgeInsets.all(15.r),
      child: InkWell(
        onTap: () {
          if (atProfile) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: detailContent.isEmpty ? post : detailContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        },
        child: Row(
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundColor: FB_SECONDARY,
            child: ClipOval(child: SizedBox.expand(child: avatarUrl.trim().isEmpty
                ? Center(child: IconTheme(data: const IconThemeData(color: FB_PRIMARY, size: 24), child: icon ?? const Icon(Icons.person)))
                : AdaptiveImage(source: avatarUrl, avatar: true))),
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
      ),
    );
  }
}

class AdaptiveImage extends StatelessWidget {
  const AdaptiveImage({super.key, required this.source, this.fit = BoxFit.cover, this.avatar = false});
  final String source;
  final BoxFit fit;
  final bool avatar;

  Widget fallback() => ColoredBox(
    color: APP_BACKGROUND,
    child: Center(child: Icon(avatar ? Icons.person : Icons.image_outlined, color: FB_PRIMARY)),
  );

  @override
  Widget build(BuildContext context) {
    final path = source.trim();
    if (path.isEmpty) return fallback();
    if (path.startsWith('https://') || path.startsWith('http://')) {
      return Image.network(path, fit: fit, errorBuilder: (_, error, stack) => fallback());
    }
    return Image.asset(path, fit: fit, errorBuilder: (_, error, stack) => fallback());
  }
}
