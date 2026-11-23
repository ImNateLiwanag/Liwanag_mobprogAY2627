import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String? hashtag;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.hashtag,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

  Widget _buildPostImage() {
    if (!widget.hasImage) {
      return const SizedBox.shrink();
    }

    final Widget imageContent =
        (widget.imagePath != null && widget.imagePath!.isNotEmpty)
            ? Image.asset(
                widget.imagePath!,
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Placeholder(),
              )
            : SizedBox(
                width: double.infinity,
                height: ScreenUtil().setHeight(180),
                child: const Placeholder(),
              );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
        child: imageContent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _UserAvatar(
                  avatarPath: widget.avatarPath,
                  radius: ScreenUtil().setSp(18),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      children: [
                        CustomText(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(14),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(13),
              color: Colors.black,
            ),
            if (widget.hashtag != null && widget.hashtag!.isNotEmpty) ...[
              SizedBox(height: ScreenUtil().setHeight(4)),
              CustomText(
                text: widget.hashtag!,
                fontSize: ScreenUtil().setSp(13),
                color: FB_PRIMARY,
              ),
            ],
            _buildPostImage(),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LikeActionButton(
                  likesCount: _likesCount,
                  isLiked: _isLiked,
                  onPressed: _toggleLike,
                ),
                _CommentActionButton(
                  onPressed: () {},
                ),
                _ShareActionButton(
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Row(
              children: [
                _UserAvatar(
                  avatarPath: widget.avatarPath,
                  radius: ScreenUtil().setSp(14),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setSp(12),
                      vertical: ScreenUtil().setSp(6),
                    ),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(15),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

class _UserAvatar extends StatelessWidget {
  final String? avatarPath;
  final double radius;

  const _UserAvatar({
    required this.radius,
    this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = avatarPath != null && avatarPath!.isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      backgroundImage: hasAvatar ? AssetImage(avatarPath!) : null,
      child: !hasAvatar
          ? Icon(
              Icons.person,
              size: radius * 1.2,
              color: Colors.grey[700],
            )
          : null,
    );
  }
}

class _LikeActionButton extends StatelessWidget {
  final int likesCount;
  final bool isLiked;
  final VoidCallback onPressed;

  const _LikeActionButton({
    required this.likesCount,
    required this.isLiked,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final color = isLiked ? FB_PRIMARY : FB_DARK_PRIMARY;

    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        Icons.thumb_up,
        size: ScreenUtil().setSp(18),
        color: color,
      ),
      label: CustomText(
        text: likesCount.toString(),
        fontSize: ScreenUtil().setSp(12),
        color: color,
        fontWeight: isLiked ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}

class _CommentActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _CommentActionButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        Icons.comment,
        size: ScreenUtil().setSp(18),
        color: FB_DARK_PRIMARY,
      ),
      label: CustomText(
        text: 'Comment',
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }
}

class _ShareActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _ShareActionButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        Icons.redo,
        size: ScreenUtil().setSp(18),
        color: FB_DARK_PRIMARY,
      ),
      label: CustomText(
        text: 'Share',
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }
}