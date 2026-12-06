import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String? post;
  final String description;
  final String? imageUrl;
  final Icon? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.description,
    this.post,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget leadingWidget;

    if (icon != null) {
      leadingWidget = CircleAvatar(
        radius: ScreenUtil().setSp(22),
        backgroundColor: FB_LIGHT_PRIMARY,
        child: icon,
      );
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      final bool isNetwork = imageUrl!.startsWith('http://') || imageUrl!.startsWith('https://');
      leadingWidget = CircleAvatar(
        radius: ScreenUtil().setSp(22),
        backgroundColor: FB_LIGHT_PRIMARY,
        backgroundImage: isNetwork
            ? NetworkImage(imageUrl!) as ImageProvider
            : AssetImage(imageUrl!),
      );
    } else {
      leadingWidget = CircleAvatar(
        radius: ScreenUtil().setSp(22),
        backgroundColor: FB_LIGHT_PRIMARY,
        child: Icon(
          Icons.person,
          size: ScreenUtil().setSp(24),
          color: FB_TEXT_COLOR_WHITE,
        ),
      );
    }

    final String titleText = post != null && post!.isNotEmpty
        ? '$name · $post'
        : name;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(12)),
      child: Row(
        children: [
          leadingWidget,
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: titleText,
                  fontSize: ScreenUtil().setSp(15),
                  color: FB_TEXT_COLOR_WHITE,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: FB_TEXT_COLOR_WHITE.withOpacity(0.7),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
        ],
      ),
    );
  }
}