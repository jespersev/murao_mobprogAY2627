import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'adaptive_image.dart';
import 'post_interaction_bar.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.profileImage = PROFILE_IMAGE,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
    this.imagePath = '',
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final String profileImage;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String imagePath;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    final int likes = widget.numOfLikes + (isLiked ? 1 : 0);

    return Card(
      color: CARD_BACKGROUND,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 21.r,
                  child: ClipOval(child: SizedBox.expand(child: AdaptiveImage(
                    source: widget.profileImageUrl.isEmpty ? widget.profileImage : widget.profileImageUrl,
                    avatar: true,
                  ))),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: TEXT_PRIMARY,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 3.h),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 11.sp,
                            color: TEXT_SECONDARY,
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.public,
                            size: 12.sp,
                            color: TEXT_SECONDARY,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 12.h),

            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: TEXT_PRIMARY,
            ),

            if (widget.hasImage || widget.imageUrl.isNotEmpty) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: SizedBox(
                  width: double.infinity,
                  height: 400,
                  child: AdaptiveImage(source: widget.imageUrl.isNotEmpty ? widget.imageUrl : widget.imagePath),
                ),
              ),
            ],

            SizedBox(height: 12.h),

            PostInteractionBar(
              liked: isLiked,
              likes: likes,
              comments: widget.numOfComments,
              shares: widget.numOfShares,
              onLike: () => setState(() => isLiked = !isLiked),
              onComment: () {},
              onShare: () {},
            ),

            SizedBox(height: 10.h),

            Row(
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundImage: const AssetImage(PROFILE_IMAGE),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: APP_BACKGROUND,
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 12.sp,
                      color: TEXT_SECONDARY,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              color: TEXT_PRIMARY,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
