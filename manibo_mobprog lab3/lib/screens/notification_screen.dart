import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // imageUrl can be a network link, an asset path, empty, or missing
  final List<Map<String, String>> _notifications = [
    {'name': 'Julian Villaflor', 'post': 'Ano, tara jay?', 'description': 'liked your post', 'imageUrl': 'assets/images/JULI.jpg'},
    {'name': 'Dwight Steven', 'post': "Let's Go Bulldogs!", 'description': 'commented on your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Maria Santos', 'post': 'Study group tonight', 'description': 'shared your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Paolo Reyes', 'post': 'Campus view', 'description': 'liked your post','imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Angela Cruz', 'post': 'Finals week', 'description': 'commented on your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Miguel Torres', 'post': 'New coffee shop', 'description': 'liked your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Bianca Lopez', 'post': 'Mobile Programming notes', 'description': 'shared your post','imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Daniel Garcia', 'post': 'Game later', 'description': 'liked your post', 'imageUrl': 'assets/images/my_photo.jpeg'},
    {'name': 'Kyla Mendoza', 'post': 'Happy birthday', 'description': 'commented on your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Cyrus Robles', 'post': 'Lab Activity 1A', 'description': 'liked your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Roben Juanatas', 'post': 'Lab Activity 1A', 'description': 'shared your post', 'imageUrl': 'assets/images/nulogo.png'},
    {'name': 'Maria Santos', 'post': 'Lab Activity 2A', 'description': 'liked your post'},
    {'name': 'Paolo Reyes', 'post': 'Lab Activity 2A', 'description': 'commented on your post', 'imageUrl': 'https://picsum.photos/id/237/200/200'},
    {'name': 'Angela Cruz', 'post': 'Lab Activity 2A', 'description': 'liked your post', 'imageUrl': ''},
    {'name': 'Miguel Torres', 'post': 'Profile photo', 'description': 'liked your photo', 'imageUrl': 'https://picsum.photos/id/1025/200/200'},
    {'name': 'Bianca Lopez', 'post': 'Profile photo', 'description': 'commented on your photo'},
    {'name': 'Daniel Garcia', 'post': 'Profile photo', 'description': 'liked your photo', 'imageUrl': 'assets/images/pfp.png'},
    {'name': 'Kyla Mendoza', 'post': 'Lab Activity 1A', 'description': 'shared your post', 'imageUrl': ''},
    {'name': 'Cyrus Robles', 'post': 'Lab Activity 3A', 'description': 'commented on your post', 'imageUrl': 'https://picsum.photos/id/64/200/200'},
    {'name': 'Roben Juanatas', 'post': 'Lab Activity 3A', 'description': 'liked your post'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item['name']!,
            post: 'Posted: ${item['post']!}',
            description: item['description']!,
            imageUrl: item['imageUrl'],
          );
        },
      ),
    );
  }
}