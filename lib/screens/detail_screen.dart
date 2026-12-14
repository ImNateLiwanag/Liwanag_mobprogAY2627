import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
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
  late int _currentLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _currentLikes = widget.numOfLikes;
  }

  void _handleLike() {
    setState(() {
      if (!_isLiked) {
        _currentLikes++;
        _isLiked = true;
      } else {
        _currentLikes--;
        _isLiked = false;
      }
    });
  }

  Widget _buildPostImage() {
    if (widget.imageUrl.isEmpty) {
      return SizedBox(height: ScreenUtil().setHeight(0));
    }
    final bool isNetwork =
        widget.imageUrl.startsWith('http://') ||
        widget.imageUrl.startsWith('https://');
    return isNetwork
        ? Image.network(
            widget.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
          )
        : Image.asset(
            widget.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
          );
  }

  Widget _buildAvatar() {
    if (widget.profileImageUrl.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: FB_LIGHT_PRIMARY,
        child: const Icon(Icons.person, color: FB_TEXT_COLOR_WHITE),
      );
    }
    final bool isNetwork =
        widget.profileImageUrl.startsWith('http://') ||
        widget.profileImageUrl.startsWith('https://');
    return CircleAvatar(
      radius: ScreenUtil().setSp(25),
      backgroundImage: isNetwork
          ? NetworkImage(widget.profileImageUrl) as ImageProvider
          : AssetImage(widget.profileImageUrl),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_DARK_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_DARK_PRIMARY,
        iconTheme: const IconThemeData(color: FB_TEXT_COLOR_WHITE),
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: FB_TEXT_COLOR_WHITE,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Container(
        color: FB_DARK_PRIMARY,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildAvatar(),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(20),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: FB_TEXT_COLOR_WHITE,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(30)),
              Divider(color: FB_TEXT_COLOR_WHITE.withOpacity(0.2)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _handleLike,
                      icon: Icon(
                        Icons.thumb_up,
                        color: _isLiked ? FB_PRIMARY : FB_TEXT_COLOR_WHITE,
                      ),
                      label: CustomText(
                        text: (_currentLikes == 0)
                            ? 'Like'
                            : _currentLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked ? FB_PRIMARY : FB_TEXT_COLOR_WHITE,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_TEXT_COLOR_WHITE,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: FB_TEXT_COLOR_WHITE),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_TEXT_COLOR_WHITE,
                      ),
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
