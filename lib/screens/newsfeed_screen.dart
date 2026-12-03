import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of ten posts.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.profileAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? profileAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Dave Calleja',
      date: 'October 11',
      text: 'gusto ko lang aminin na bading kayo!',
      likes: 100,
      profileAsset: 'assets/images/pfp1.png',
      imageAsset: null,
    ),
    Post(
      authorName: "Postor Arjay",
      date: 'December 2',
      text: 'tapos na ako mama!',
      likes: 200,
      profileAsset: 'assets/images/pfp2.png',
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/malupitongrad(1).png',
    ),
    Post(
      authorName: 'Mika Santos',
      date: 'December 3',
      text: 'Starting the day with a little progress on my Flutter project.',
      likes: 34,
      profileAsset: 'assets/images/shrek.png',
    ),
    Post(
      authorName: 'Liam Reyes',
      date: 'December 2',
      text: 'A quick study break with friends makes the long days easier.',
      likes: 28,
      profileAsset: 'assets/images/baby.png',
    ),
    Post(
      authorName: 'Andrea Cruz',
      date: 'December 1',
      text: 'Finally got my first scrollable list working!',
      likes: 51,
      profileAsset: 'assets/images/shrek.png',
    ),
    Post(
      authorName: 'Noah Garcia',
      date: 'November 30',
      text: 'Sharing a small win from today: one more feature finished.',
      likes: 19,
      imageAsset: 'assets/images/shrek.png',
      profileAsset: 'assets/images/baby.png',
    ),
    Post(
      authorName: 'Sofia Ramos',
      date: 'November 29',
      text: 'Remember to take breaks, drink water, and keep going.',
      likes: 42,
      profileAsset: 'assets/images/malupitongrad(1).png',
    ),
    Post(
      authorName: 'Ethan Flores',
      date: 'November 28',
      text: 'Working through layouts one widget at a time.',
      likes: 16,
      profileAsset: 'assets/images/shrek.png',
    ),
    Post(
      authorName: 'Ava Mendoza',
      date: 'November 27',
      text: 'Good conversations and good ideas from our study group today.',
      likes: 37,
      profileAsset: 'assets/images/baby.png',
    ),
    Post(
      authorName: 'Kai Dela Cruz',
      date: 'November 26',
      text: 'New week, fresh goals. What are you learning?',
      likes: 23,
      profileAsset: 'assets/images/malupitongrad(1).png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          profileAsset: post.profileAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
