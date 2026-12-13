import '../constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int numOfLikes;

  @override
  void initState() {
    super.initState();
    numOfLikes = widget.numOfLikes;
  }

  ImageProvider imageProvider(String path) {
    return path.startsWith('http://') || path.startsWith('https://')
        ? NetworkImage(path)
        : AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              widget.imageUrl == ''
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : Image(image: imageProvider(widget.imageUrl),
                      width: double.infinity,
                      height: ScreenUtil().setHeight(260),
                      fit: BoxFit.contain,
                      errorBuilder: (_, error, stack) => const Icon(Icons.image_outlined)),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    widget.profileImageUrl == ''
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setSp(25),
                            backgroundImage: imageProvider(widget.profileImageUrl),
                            onBackgroundImageError: (_, __) {},
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: widget.userName, fontSize: ScreenUtil().setSp(20),
                            color: Colors.black, fontWeight: FontWeight.bold),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(text: widget.date, fontSize: ScreenUtil().setSp(15), color: Colors.grey),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(Icons.public, color: Colors.grey, size: ScreenUtil().setSp(18)),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                alignment: Alignment.centerLeft,
                child: CustomText(text: widget.postContent, fontSize: ScreenUtil().setSp(18), color: Colors.black),
              ),
              SizedBox(height: ScreenUtil().setHeight(30)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () => setState(() => numOfLikes++),
                      icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                      label: CustomText(text: numOfLikes == 0 ? 'Like' : numOfLikes.toString(),
                          fontSize: ScreenUtil().setSp(12), color: FB_DARK_PRIMARY),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                      label: CustomText(text: 'Comment', fontSize: ScreenUtil().setSp(12), color: FB_DARK_PRIMARY),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                      label: CustomText(text: 'Share', fontSize: ScreenUtil().setSp(12), color: FB_DARK_PRIMARY),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
