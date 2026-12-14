import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<dynamic> _accounts = [
    {'name': 'NU CCIT', 'avatarPath': 'assets/images/NUCCITLogo_Black.png'},
    {'name': 'ZOMBIEzz', 'avatarPath': 'assets/images/zomb.jpg'},
    {'name': 'Nate Liwanag', 'avatarPath': 'assets/images/kass.jpg'},
    {'name': 'Milan Liwanag', 'avatarPath': 'assets/images/owl.jpg'},
  ];

  static const List<String> _actions = [
    'reacted to your post',
    'shared your post',
    'liked your post',
    'commented on your post',
  ];

  late final List<dynamic> _items;

  @override
  void initState() {
    super.initState();
    _items = List.generate(10, (index) {
      final account = _accounts[index % _accounts.length];
      final action = _actions[index % _actions.length];

      return {
        'name': account['name'],
        'avatarPath': account['avatarPath'],
        'post': 'Flutter Activity',
        'desc': '$action • ${index + 2}m ago',
        'date': 'December ${10 + index}',
        'numOfLikes': (index + 1) * 15,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_DARK_PRIMARY,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _items.length,
        separatorBuilder: (context, index) =>
            Divider(height: 1, color: FB_TEXT_COLOR_WHITE.withOpacity(0.15)),
        itemBuilder: (context, index) {
          final item = _items[index];
          return CustomInformation(
            name: item['name'],
            post: item['post'],
            description: item['desc'],
            profileImageUrl: item['avatarPath'],
            date: item['date'],
            numOfLikes: item['numOfLikes'],
          );
        },
      ),
    );
  }
}
