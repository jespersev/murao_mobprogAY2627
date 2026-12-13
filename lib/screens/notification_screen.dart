import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'Ryan Garcia',
      'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/b/b2/Ryan_Garc%C3%ADa.png',
      'post': 'liked your post.',
      'description': 'December 13',
    },
    {
      'name': 'LeBron James',
      'imageUrl': 'assets/images/lbj.png',
      'postImageUrl': 'assets/images/sunshine.jpg',
      'postContent': 'More than a game.',
      'numOfLikes': '2017',
      'post': 'shared a new post.',
      'description': 'December 13',
    },
    {
      'name': 'Gervonta Davis',
      'imageUrl': 'assets/images/tank.jpg',
      'post': 'sent you a friend request.',
      'description': 'December 13',
    },
    {
      'name': 'Manny Pacquiao',
      'imageUrl': 'assets/images/pac.jpg',
      'post': 'reacted to your photo.',
      'description': 'December 13',
    },
    {
      'name': 'Canelo Alvarez',
      'imageUrl': 'assets/images/can.jpg',
      'post': 'commented on your post.',
      'description': 'December 12',
    },
    {
      'name': 'Lamine Yamal',
      'imageUrl': 'assets/images/lm.jpg',
      'post': 'started following you.',
      'description': 'December 12',
    },
    {
      'name': 'Mike Tyson',
      'imageUrl': 'assets/images/mt.jpg',
      'post': 'liked your photo.',
      'description': 'December 12',
    },
    {
      'name': 'Ilia Topuria',
      'imageUrl': 'assets/images/top.png',
      'post': 'mentioned you in a comment.',
      'description': 'December 12',
    },
    {
      'name': 'Nate Diaz',
      'post': 'sent you a friend request.',
      'description': 'December 11',
    },
    {
      'name': 'Max Holloway',
      'post': 'shared your post.',
      'description': 'December 11',
    },
    {
      'name': 'Lionel Messi',
      'post': 'liked your post.',
      'description': 'December 11',
    },
    {
      'name': 'Cristiano Ronaldo',
      'post': 'started following you.',
      'description': 'December 11',
    },
    {
      'name': 'Ben Simmons',
      'post': 'liked your post.',
      'description': 'December 10',
    },
    {
      'name': 'Stephen Curry',
      'post': 'shared your post.',
      'description': 'December 10',
    },
    {
      'name': 'Kevin Durant',
      'post': 'replied to your comment.',
      'description': 'December 10',
    },
    {
      'name': 'Conor McGregor',
      'post': 'sent you a friend request.',
      'description': 'December 9',
    },
    {
      'name': 'Jon Jones',
      'post': 'viewed your profile.',
      'description': 'December 9',
    },
    {
      'name': 'Islam Makhachev',
      'post': 'sent you a friend request.',
      'description': 'December 9',
    },
    {
      'name': 'Khabib Nurmagomedov',
      'post': 'reacted to your post.',
      'description': 'December 8',
    },
    {
      'name': 'Alex Pereira',
      'post': 'commented: Chama!',
      'description': 'December 8',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CARD_BACKGROUND,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) {
          return const Divider(height: 1, thickness: 1, color: APP_DIVIDER);
        },
        itemBuilder: (context, index) {
          final item = notifications[index];

          return notif.CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImageUrl: item['imageUrl'] ?? '',
            date: item['description'] ?? '',
            detailContent: item['postContent'] ?? item['post']!,
            imageUrl: item['postImageUrl'] ?? '',
            numOfLikes: int.tryParse(item['numOfLikes'] ?? '') ?? 0,
          );
        },
      ),
    );
  }
}
