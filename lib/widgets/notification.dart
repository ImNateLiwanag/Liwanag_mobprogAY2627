import '../constants.dart';
import '../widgets/custom_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.description,
    this.avatarPath,
  });

  final String name;
  final String description;
  final String? avatarPath;

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = avatarPath != null && avatarPath!.isNotEmpty;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundColor: FB_LIGHT_PRIMARY,
            backgroundImage: hasAvatar ? AssetImage(avatarPath!) : null,
            child: !hasAvatar
                ? Icon(
                    Icons.person,
                    size: ScreenUtil().setSp(28),
                    color: FB_TEXT_COLOR_WHITE,
                  )
                : null,
          ),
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
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(13),
                  color: FB_TEXT_COLOR_WHITE.withOpacity(0.8),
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
