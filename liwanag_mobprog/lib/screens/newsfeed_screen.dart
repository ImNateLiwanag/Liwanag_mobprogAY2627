import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Milan Liwanag',
          postContent: 'YO',
          hashtag: '#flutter',
          numOfLikes: 100,
          date: 'October 11',
          avatarPath: 'assets/images/owl.jpg',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'NU CCIT',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          hashtag: '#NUCCIT',
          numOfLikes: 200,
          date: 'December 2',
          avatarPath: 'assets/images/NUCCITLogo_Black.png',
          hasImage: true,
          imagePath: 'assets/images/NUCCITLogo_White.png',
        ),
      ],
    );
  }
}