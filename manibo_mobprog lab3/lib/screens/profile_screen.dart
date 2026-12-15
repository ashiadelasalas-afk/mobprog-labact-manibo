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

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Enhancement 2: your own numbers
  final String _followers = '1.2K';
  final String _following = '348';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover photo and profile picture
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: 200.h,
                  width: double.infinity,
                  child: AppImage(
                    url: 'assets/images/nya.png',
                    width: double.infinity,
                    height: 200.h,
                    fallback: Container(color: FB_LIGHT_PRIMARY),
                  ),
                ),
                Positioned(
                  bottom: -50.h,
                  left: 20.w,
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: AppAvatar(
                          name: PROFILE_NAME,
                          url: PROFILE_PIC,
                          radius: 50.r,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 15.r,
                          backgroundColor: Colors.grey[300],
                          child: Icon(
                            Icons.camera_alt,
                            size: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 58.h),

            // Name, followers, buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: PROFILE_NAME,
                    fontSize: 20.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    children: [
                      CustomText(
                        text: _followers,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: 5.w),
                      CustomText(
                        text: 'followers',
                        fontSize: 15.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                      SizedBox(width: 5.w),
                      Icon(Icons.circle, size: 5.sp, color: Colors.grey),
                      SizedBox(width: 5.w),
                      CustomText(
                        text: _following,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: 5.w),
                      CustomText(
                        text: 'following',
                        fontSize: 15.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      CustomButton(buttonName: 'Follow', onPressed: () {}),
                      SizedBox(width: 10.w),
                      CustomButton(
                        buttonName: 'Message',
                        onPressed: () {},
                        buttonType: 'outlined',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),

            // Tabs
            TabBar(
              controller: _tabController,
              indicatorColor: FB_DARK_PRIMARY,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            _currentTab(),
          ],
        ),
      ),
    );
  }

  Widget _currentTab() {
    switch (_tabController.index) {
      case 1:
        return _about();
      case 2:
        return _photos();
      default:
        return _posts();
    }
  }

  Widget _posts() {
    return const Column(
      children: [
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'Lab Activity 3A is almost done!',
          numOfLikes: 25,
          date: 'December 4',
          profileImageUrl: PROFILE_PIC,
        ),
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'GO NU!',
          numOfLikes: 40,
          date: 'December 3',
          imageUrl: 'assets/images/bark.png',
          profileImageUrl: PROFILE_PIC,
        ),
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'Asset image test using PostCard.',
          numOfLikes: 61,
          date: 'December 2',
          imageUrl: 'assets/images/my_photo.jpeg',
          profileImageUrl: PROFILE_PIC,
        ),
        PostCard(
          userName: PROFILE_NAME,
          postContent: 'Sana tumagos ngayong 2nd term!',
          date: 'December 1',
          profileImageUrl: PROFILE_PIC,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'National University Manila',
          description: 'BS Information Technology, 2nd year',
          icon: Icon(Icons.school, size: 35.sp),
        ),
        CustomInformation(
          name: 'Skills',
          post: 'Flutter, PHP, MySQL',
          description: 'and JavaScript',
          icon: Icon(Icons.code, size: 35.sp),
        ),
        CustomInformation(
          name: 'Currently building',
          post: APP_NAME,
          description: 'my Mobile Programming app',
          icon: Icon(Icons.phone_android, size: 35.sp),
        ),
        const CustomInformation(
          name: 'Instagram',
          post: 'jheceee_',
          description: 'Follow me!',
          imageUrl: 'assets/images/ig.png',
        ),
      ],
    );
  }

  Widget _photos() {
    final List<String> photos = [
      'assets/images/nya.png',
      'assets/images/me.png',
      'assets/images/JULI.jpg',
      PROFILE_PIC,
      '', 
    ];
GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
  ),
  itemCount: photos.length, // not a fixed number like 5
  itemBuilder: (context, index) {
    return Image.asset(photos[index], fit: BoxFit.cover);
  },
)

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(20.w),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos
          .map<Widget>(
            (url) => ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AppImage(url: url),
            ),
          )
          .toList(),
    );
  }
}