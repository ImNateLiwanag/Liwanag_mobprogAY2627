import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'userName': 'Milan Liwanag',
      'postContent': 'YO! Welcome to my social media app.',
      'hashtag': '#flutter',
      'numOfLikes': 100,
      'date': 'November 20',
      'avatarPath': 'assets/images/owl.jpg',
      'hasImage': false,
    },
    {
      'userName': 'NU CCIT',
      'postContent': 'Kicking off the holiday season with ICpEP-NCR!',
      'hashtag': '#NUCCIT',
      'numOfLikes': 200,
      'date': 'November 21',
      'avatarPath': 'assets/images/NUCCITLogo_Black.png',
      'hasImage': true,
      'imagePath': 'assets/images/NUCCITLogo_White.png',
    },
    {
      'userName': 'Nate Liwanag',
      'postContent': 'LOL IS LIFE',
      'hashtag': '#KASSAMAIN',
      'numOfLikes': 85,
      'date': 'November 22',
      'avatarPath': 'assets/images/kass.jpg',
      'hasImage': true,
      'imagePath': 'assets/images/kasss.jpg',
    },
    {
      'userName': 'CoderZzz',
      'postContent': 'Keep practicing and improving your skills!',
      'hashtag': '#programming',
      'numOfLikes': 350,
      'date': 'November 23',
      'hasImage': false,
    },
    {
      'userName': 'NanayMo',
      'postContent': 'Ngekk',
      'hashtag': '#studentlife',
      'numOfLikes': 150,
      'date': 'November 24',
      'avatarPath': 'assets/images/grandma.jpg',
      'hasImage': true,
      'imagePath': 'assets/images/komputer.jpg',
    },
    {
      'userName': 'Edward Nguyen',
      'postContent': 'Sarap!!!!!!!!!!!!!!',
      'hashtag': '#Mukbang',
      'numOfLikes': 67,
      'date': 'November 25',
      'hasImage': true,
      'imagePath': 'assets/images/lasagna.jpg',
    },
    {
      'userName': 'Flutter Community',
      'postContent': 'Building beautiful interfaces with Flutter.',
      'hashtag': '#flutterdev',
      'numOfLikes': 420,
      'date': 'November 26',
      'hasImage': false,
    },
    {
      'userName': 'ZOMBIEzz',
      'postContent': 'ALAWS UTAK YARN?',
      'numOfLikes': 230,
      'date': 'November 27',
      'avatarPath': 'assets/images/zomb.jpg',
      'hasImage': true,
      'imagePath': 'assets/images/utak.jpg',
    },
    {
      'userName': 'ALEX B. CARLOS',
      'postContent': 'KAPAGOOOOOOOOOOOOOOOOODDDDDD:(',
      'hashtag': '#GODPANAKOBES',
      'numOfLikes': 95,
      'date': 'November 28',
      'avatarPath': 'assets/images/kitty.jpg',
      'hasImage': true,
      'imagePath': 'assets/images/garden.jpg',
    },
    {
      'userName': 'Flutter Community',
      'postContent': 'What are you currently learning?',
      'hashtag': '#community',
      'numOfLikes': 510,
      'date': 'November 29',
      'hasImage': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          hashtag: post['hashtag'] as String?,
          numOfLikes: post['numOfLikes'] as int? ?? 0,
          date: post['date'] as String,
          profileImageUrl: post['avatarPath'] as String?,
          hasImage: post['hasImage'] as bool? ?? false,
          imagePath: post['imagePath'] as String?,
        );
      },
    );
  }
}