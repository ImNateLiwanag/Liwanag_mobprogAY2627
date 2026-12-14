import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String? post;
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.description,
    this.post,
    this.icon = const Icon(Icons.person, color: FB_TEXT_COLOR_WHITE),
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.imageUrl = '',
    this.numOfLikes = 0,
  });

  @override
  Widget build(BuildContext context) {
    // Enhancement 2: Use profileImageUrl (or imageUrl fallback) if available; otherwise show person icon
    final String activeImage = profileImageUrl.isNotEmpty
        ? profileImageUrl
        : imageUrl;

    Widget avatarWidget;
    if (activeImage.isNotEmpty) {
      final bool isNetwork =
          activeImage.startsWith('http://') ||
          activeImage.startsWith('https://');
      avatarWidget = CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: FB_LIGHT_PRIMARY,
        backgroundImage: isNetwork
            ? NetworkImage(activeImage) as ImageProvider
            : AssetImage(activeImage),
      );
    } else {
      avatarWidget = CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: FB_LIGHT_PRIMARY,
        child: icon,
      );
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (!atProfile) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: activeImage,
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            avatarWidget,
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(18),
                    color: FB_TEXT_COLOR_WHITE,
                    fontWeight: FontWeight.w800,
                  ),
                  if (post != null && post!.isNotEmpty)
                    CustomText(
                      text: 'Posted: $post',
                      fontSize: ScreenUtil().setSp(13),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_TEXT_COLOR_WHITE.withOpacity(0.85),
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
          ],
        ),
      ),
    );
  }
}
