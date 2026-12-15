import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;

  // Show the image area if hasImage is true OR an image value is given
  bool get _showImage => hasImage || (imageUrl ?? '').trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppAvatar(name: userName, url: profileImageUrl, radius: 20.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 3.w),
                          Icon(Icons.public, color: Colors.grey, size: 14.sp),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 5.h),
            CustomText(
              text: postContent,
              fontSize: 12.sp,
              color: Colors.black,
            ),
            SizedBox(height: 5.h),
            if (_showImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage(
                  url: imageUrl,
                  width: double.infinity,
                  height: 200.h,
                ),
              ),
            SizedBox(height: 5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  onTap: () => debugPrint('Liked'),
                ),
                _ActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            Row(
              children: [
                AppAvatar(name: userName, url: profileImageUrl, radius: 14.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.w),
                    alignment: Alignment.centerLeft,
                    height: 28.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

/// Loads a network image (starts with http) or an asset image.
/// If the value is empty or fails to load, it shows the fallback.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final Widget placeholder = fallback ??
        SizedBox(width: width, height: height, child: const Placeholder());
    final String value = (url ?? '').trim();

    if (value.isEmpty) return placeholder;

    if (value.startsWith('http')) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => placeholder,
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}

/// Round profile picture. Falls back to the first letter of the name.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.name,
    required this.radius,
    this.url,
  });

  final String name;
  final double radius;
  final String? url;

  @override
  Widget build(BuildContext context) {
    final Widget initial = CircleAvatar(
      radius: radius,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: CustomText(
        text: name.isNotEmpty ? name[0].toUpperCase() : '?',
        fontSize: radius * 0.9,
        color: FB_DARK_PRIMARY,
        fontWeight: FontWeight.bold,
      ),
    );

    if ((url ?? '').trim().isEmpty) return initial;

    return ClipOval(
      child: AppImage(
        url: url,
        width: radius * 2,
        height: radius * 2,
        fallback: initial,
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: FB_DARK_PRIMARY, size: 20.sp),
            SizedBox(width: 6.w),
            CustomText(text: label, fontSize: 12.sp, color: FB_DARK_PRIMARY),
          ],
        ),
      ),
    );
  }
}