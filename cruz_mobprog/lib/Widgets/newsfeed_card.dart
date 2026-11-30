import 'package:flutter/material.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? imagePath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imagePath,
  });

  Widget actionButton(
    IconData icon,
    String label,
  ) {
    return Expanded(
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(
          icon,
          color: Colors.grey,
        ),
        label: Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/150?img=5',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                      Text(
                        date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            CustomText(
              text: postContent,
              fontSize: 14,
              color: Colors.black,
            ),

            const SizedBox(height: 10),

            if (imagePath != null)
              Image.asset(
                imagePath!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

            const SizedBox(height: 10),

            Text('$numOfLikes Likes'),

            const Divider(),

            Row(
              children: [
                actionButton(
                  Icons.thumb_up_alt_outlined,
                  'Like',
                ),
                actionButton(
                  Icons.comment_outlined,
                  'Comment',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}