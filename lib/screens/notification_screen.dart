import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<({String name, String post, String description})>
  _notifications = [
    (name: 'Mika Santos', post: 'your photo', description: 'liked your post.'),
    (
      name: 'Liam Reyes',
      post: 'your update',
      description: 'commented on your post.',
    ),
    (name: 'Andrea Cruz', post: 'your photo', description: 'liked your post.'),
    (
      name: 'Noah Garcia',
      post: 'your project',
      description: 'shared your post.',
    ),
    (
      name: 'Sofia Ramos',
      post: 'your update',
      description: 'mentioned you in a comment.',
    ),
    (name: 'Ethan Flores', post: 'your photo', description: 'liked your post.'),
    (
      name: 'Ava Mendoza',
      post: 'your study update',
      description: 'commented: Great work!',
    ),
    (name: 'Kai Dela Cruz', post: 'your post', description: 'liked your post.'),
    (
      name: 'Mika Santos',
      post: 'your project',
      description: 'commented on your post.',
    ),
    (name: 'Liam Reyes', post: 'your photo', description: 'liked your post.'),
    (
      name: 'Andrea Cruz',
      post: 'your update',
      description: 'shared your post.',
    ),
    (
      name: 'Noah Garcia',
      post: 'your study note',
      description: 'mentioned you in a comment.',
    ),
    (name: 'Sofia Ramos', post: 'your photo', description: 'liked your post.'),
    (
      name: 'Ethan Flores',
      post: 'your project',
      description: 'commented: Looking good!',
    ),
    (name: 'Ava Mendoza', post: 'your update', description: 'liked your post.'),
    (
      name: 'Kai Dela Cruz',
      post: 'your photo',
      description: 'commented on your post.',
    ),
    (name: 'Mika Santos', post: 'your post', description: 'liked your post.'),
    (
      name: 'Liam Reyes',
      post: 'your project',
      description: 'mentioned you in a comment.',
    ),
    (name: 'Andrea Cruz', post: 'your update', description: 'liked your post.'),
    (
      name: 'Noah Garcia',
      post: 'your photo',
      description: 'commented: Nice one!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return notif.Notification(
            name: notification.name,
            post: notification.post,
            description: notification.description,
          );
        },
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: AppColors.lightGrey),
      ),
    );
  }
}
