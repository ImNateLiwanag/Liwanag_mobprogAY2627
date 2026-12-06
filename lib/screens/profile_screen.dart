import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: FB_DARK_PRIMARY,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images6.alphacoders.com/134/thumb-1920-1342064.jpeg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/images/owl.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Milan Nathaniel A. Liwanag',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '1.2K',
                          fontSize: ScreenUtil().setSp(15),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: const Color.fromARGB(255, 255, 30, 30),
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '450',
                          fontSize: ScreenUtil().setSp(15),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: const Color.fromARGB(255, 255, 30, 30),
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          fontColor: const Color(0xFF1B5BD3),
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          fontColor: FB_TEXT_COLOR_WHITE,
                          outlineColor: FB_TEXT_COLOR_WHITE,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(600),
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        PostCard(
          userName: 'Milan Nathaniel A. Liwanag',
          postContent: 'Gothic FakeBook!!!',
          numOfLikes: 142,
          date: 'December 7',
          profileImageUrl: 'assets/images/owl.jpg',
        ),
        PostCard(
          userName: 'Milan Nathaniel A. Liwanag',
          postContent: 'My Dog is so cute!',
          numOfLikes: 98,
          date: 'December 5',
          hasImage: true,
          imagePath: 'https://static.vecteezy.com/system/resources/previews/059/227/694/large_2x/funny-portrait-of-a-white-brussels-griffon-dog-on-a-yellow-background-funny-dog-selective-focus-photo.jpg',
          profileImageUrl: 'assets/images/owl.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Tambay',
          post: 'National University Manila',
          description: 'BS Information Technology • Specializing in MWA',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        const CustomInformation(
          name: 'Lives in',
          post: 'Manila, Philippines',
          description: 'From Metro Manila',
          icon: Icon(Icons.home, color: FB_TEXT_COLOR_WHITE),
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Since 2077',
          description: 'Status',
          icon: Icon(
            Icons.favorite,
            color: FB_PRIMARY,
            size: ScreenUtil().setSp(24),
          ),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(10),
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://www.japanrailclub.com/wp-content/uploads/2024/11/YourName-8.jpg',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(4),
          color: FB_LIGHT_PRIMARY,
          child: Image.network(
            'https://www.annees-de-pelerinage.com/wp-content/uploads/2017/01/japan-view-on-mount-fuji-cherry-blossom.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          color: FB_LIGHT_PRIMARY,
          child: Image.asset(
            'assets/images/Dog.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Image.asset(
          'assets/images/owl.jpg',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}