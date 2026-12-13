import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: CARD_BACKGROUND,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).width * 777 / 2023,
                    decoration: BoxDecoration(
                      color: FB_SECONDARY,
                      image: const DecorationImage(
                        image: AssetImage('assets/images/vcwall.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(PROFILE_IMAGE),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: FB_SECONDARY,
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: TEXT_PRIMARY,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Jesper Sev Murao',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: TEXT_PRIMARY,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '7M',
                          fontSize: ScreenUtil().setSp(15),
                          color: TEXT_PRIMARY,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: TEXT_SECONDARY,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: TEXT_SECONDARY,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '7',
                          fontSize: ScreenUtil().setSp(15),
                          color: TEXT_PRIMARY,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: TEXT_SECONDARY,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', fontColor: FB_TEXT_COLOR_WHITE, onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined', fontColor: FB_PRIMARY, outlineColor: FB_PRIMARY,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_PRIMARY,
                dividerColor: APP_DIVIDER,
                onTap: (index) => setState(() => selectedTab = index),
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: selectedTab == 0 ? FB_PRIMARY : TEXT_PRIMARY,
                      fontWeight: selectedTab == 0 ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: selectedTab == 1 ? FB_PRIMARY : TEXT_PRIMARY,
                      fontWeight: selectedTab == 1 ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: selectedTab == 2 ? FB_PRIMARY : TEXT_PRIMARY,
                      fontWeight: selectedTab == 2 ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
              [ _posts(), _about(), _photos() ][selectedTab],
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        PostCard(userName: 'Jesper Sev Murao', postContent: 'Wassup!', date: 'October 11', numOfLikes: 767, numOfComments: 77, numOfShares: 7),
        PostCard(userName: 'Jesper Sev Murao', postContent: 'Why not?', date: 'November 12', numOfLikes: 2017, numOfComments: 130, numOfShares: 77, imageUrl: 'assets/images/wb.jpg'),
        PostCard(userName: 'Jesper Sev Murao', postContent: 'Nothing Was the Same.', date: 'December 7', numOfLikes: 1413, numOfComments: 143, numOfShares: 27, imageUrl: 'assets/images/blue.jpg'),
        PostCard(userName: 'Jesper Sev Murao', postContent: 'Luxury in blue.', date: 'December 7', numOfLikes: 707, numOfComments: 17, numOfShares: 7, imageUrl: 'assets/images/lv.jpg'),
        PostCard(userName: 'Jesper Sev Murao', postContent: 'See you in Vice City.', date: 'December 7', numOfLikes: 777, numOfComments: 27, numOfShares: 17, imageUrl: 'assets/images/vc.jpg'),
      ],
    );
  }

  Widget _about() {
    return Column(children: const [
      CustomInformation(atProfile: true, name: 'Works at', post: 'NBA', description: 'Courtside Water Distributor', icon: Icon(Icons.sports_basketball)),
      CustomInformation(atProfile: true, name: 'Studies at', post: 'National University Manila', description: 'BS Information Technology', imageUrl: 'assets/images/NUCCITLogo_Black.png'),
      CustomInformation(atProfile: true, name: 'Lives in', post: 'Marikina City, Philippines', description: '', icon: Icon(Icons.location_on)),
      CustomInformation(atProfile: true, name: 'Relationship status', post: 'Single', description: '', icon: Icon(Icons.favorite)),
      CustomInformation(atProfile: true, name: 'Birthday', post: 'January 7', description: '', icon: Icon(Icons.cake)),
    ]);
  }

  Widget _photos() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: const [
        AdaptiveImage(source: 'assets/images/wb.jpg'),
        AdaptiveImage(source: 'assets/images/blue.jpg'),
        AdaptiveImage(source: 'assets/images/lv.jpg'),
        AdaptiveImage(source: 'assets/images/vc.jpg'),
      ],
    );
  }
}
