
import 'package:flutter/material.dart';
import '../Widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Gabriel Cruz',
          postContent: 'Kamusta',
          numOfLikes: 1000,
          date: 'October 11',
        ),

        PostCard(
          userName: 'Lebron Jahamas',
          postContent:
              'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 250,
          date: 'December 2',
        ),
      ],
    );
  }
}