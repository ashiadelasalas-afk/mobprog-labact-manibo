import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.likes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String content;
  final String date;
  final int likes;
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;
}

const List<Post> posts = [
  Post(
    userName: 'Jhecee Manibo',
    content: 'Lab Activity 3A in progress!',
    date: 'December 4',
    likes: 25,
    imageUrl: 'assets/images/my_photo.jpeg',
    profileImageUrl: PROFILE_PIC,
  ),
  Post(
    userName: 'Julian Villaflor',
    content: 'Ano, tara j?',
    date: 'October 11',
    likes: 100,
    profileImageUrl: 'assets/images/JULI.jpg',
  ),
  Post(
    userName: 'Dwight Steven',
    content: "Let's Go Bulldogs!",
    date: 'December 2',
    likes: 200,
    imageUrl: 'assets/images/sample_post.png',
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Maria Santos',
    content: 'Anyone up for a study group tonight?',
    date: 'November 28',
    likes: 34,
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Julian Villaflor',
    content: 'Happy Birthday!',
    date: 'December 9',
    likes: 999,
    hasImage: true,
    imageUrl: 'assets/images/me.png',
    profileImageUrl: 'assets/images/JULI.jpg',
  ),
  Post(
    userName: 'Angela Cruz',
    content: 'Finals week is coming. Good luck everyone!',
    date: 'November 26',
    likes: 152,
    imageUrl: 'assets/images/final.jpg',
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Miguel Torres',
    content: 'New coffee shop near school, so good!',
    date: 'November 25',
    likes: 61,
    hasImage: true,
    imageUrl: 'assets/images/cafe.jpg',
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Bianca Lopez',
    content: 'Cutieee!',
    date: 'November 24',
    likes: 48,
    hasImage: true,
    imageUrl: 'assets/images/pussy.jpg',
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Daniel Garcia',
    content: 'Who else is watching the game later?',
    date: 'November 23',
    likes: 73,
    profileImageUrl: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Kyla Mendoza',
    content: 'Mapapa ganto ka nalang sa!',
    date: 'November 22',
    likes: 119,
    imageUrl: 'assets/images/kiss.jpg',
    profileImageUrl:'assets/images/nulogo.png',
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
        );
      },
    );
  }
}