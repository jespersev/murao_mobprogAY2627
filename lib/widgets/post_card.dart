import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'custom_info.dart' show AdaptiveImage;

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
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: widget.userName,
                postContent: widget.postContent,
                date: widget.date,
                numOfLikes: likes,
                imageUrl: widget.imageUrl.isNotEmpty
                    ? widget.imageUrl
                    : (widget.hasImage ? widget.imagePath : ''),
                profileImageUrl: widget.profileImageUrl.isNotEmpty
                    ? widget.profileImageUrl : widget.profileImage,
              ),
            ),
          );
        },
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
      ),
    );
  }
}

class PostInteractionBar extends StatelessWidget {
  const PostInteractionBar({
    super.key, required this.liked, required this.likes,
    required this.comments, required this.shares,
    required this.onLike, required this.onComment, required this.onShare,
  });

  final bool liked;
  final int likes, comments, shares;
  final VoidCallback onLike, onComment, onShare;

  Widget _action(String label, int count, Color color,
      VoidCallback callback) {
    return Expanded(
      child: TextButton(
        onPressed: callback,
        style: TextButton.styleFrom(
          foregroundColor: color,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPaint(size: const Size(24, 24), painter: _InteractionIcon(label, color, label == 'Like' && liked)),
            const SizedBox(width: 4),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text('$label $count', style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w500, color: color,
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      _action('Like', likes, liked ? FB_PRIMARY : TEXT_PRIMARY, onLike),
      _action('Comment', comments,
          TEXT_PRIMARY, onComment),
      _action('Share', shares, TEXT_PRIMARY, onShare),
    ]);
  }
}

class _InteractionIcon extends CustomPainter {
  const _InteractionIcon(this.kind, this.color, this.filled);
  final String kind;
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path();
    if (kind == 'Like') {
      path.moveTo(12, 21);
      path.cubicTo(10, 19, 2, 13, 2, 7.8);
      path.cubicTo(2, 2.3, 8.6, 1, 12, 6);
      path.cubicTo(15.4, 1, 22, 2.3, 22, 7.8);
      path.cubicTo(22, 13, 14, 19, 12, 21);
      path.close();
      if (filled) pen.style = PaintingStyle.fill;
    } else if (kind == 'Comment') {
      path.moveTo(21, 11.5);
      path.cubicTo(21, 17, 16, 21, 10.5, 20);
      path.lineTo(3, 22);
      path.lineTo(5, 16.5);
      path.cubicTo(0, 10, 4, 2, 12, 2);
      path.cubicTo(17.5, 2, 21, 6, 21, 11.5);
      path.close();
    } else {
      path.moveTo(22, 2);
      path.lineTo(15, 22);
      path.lineTo(10, 14);
      path.lineTo(2, 9);
      path.close();
      path.moveTo(10, 14);
      path.lineTo(22, 2);
    }
    canvas.drawPath(path, pen);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _InteractionIcon oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color ||
      oldDelegate.filled != filled;
}
