import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/notification.dart' as notif;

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
    {'name': 'NanayMo', 'avatarPath': 'assets/images/grandma.jpg'},
    {'name': 'ALEX B. CARLOS', 'avatarPath': 'assets/images/kitty.jpg'},
    {'name': 'Flutter Community', 'avatarPath': null},
    {'name': 'CoderZzz', 'avatarPath': null},
    {'name': 'Edward Nguyen', 'avatarPath': null},
    {'name': 'Milan Liwanag', 'avatarPath': 'assets/images/owl.jpg'},
  ];

  static const List<String> _actions = [
    'reacted to your post',
    'shared your post',
    'liked your post',
    'commented on your post',
    'reacted to your photo',
  ];

  static const List<String> _times = [
    '2m ago',
    '8m ago',
    '15m ago',
    '27m ago',
    '42m ago',
    '1h ago',
    '2h ago',
    '4h ago',
    '6h ago',
    '9h ago',
  ];

  late final List<dynamic> _items;

  @override
  void initState() {
    super.initState();
    _items = List.generate(20, (index) {
      final account = _accounts[index % _accounts.length];
      final action = _actions[index % _actions.length];
      final timeAgo = _times[index % _times.length];

      return {
        'name': account['name'],
        'avatarPath': account['avatarPath'],
        'desc': '$action • $timeAgo',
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
          return notif.Notification(
            name: item['name'],
            description: item['desc'],
            avatarPath: item['avatarPath'],
          );
        },
      ),
    );
  }
}
