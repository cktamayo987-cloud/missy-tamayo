import 'package:flutter/material.dart';

class NewsFeedCard extends StatelessWidget {
  final String name;
  final String time;
  final String message;
  final String likes;
  final String comments;
  final String imageUrl;
  final String profileUrl;

  const NewsFeedCard({
    super.key,
    required this.name,
    required this.time,
    required this.message,
    required this.likes,
    required this.comments,
    required this.imageUrl,
    required this.profileUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(profileUrl),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF050505),
                        ),
                      ),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF65676B),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Text(
              message,
              style: const TextStyle(fontSize: 14),
            ),
          ),

          Image.asset(
            imageUrl,
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('👍 $likes',
                    style: const TextStyle(fontSize: 12)),
                Text('$comments comments',
                    style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),

          const Divider(height: 1),

          SizedBox(
            height: 44,
            child: Row(
              children: [
                _button(Icons.thumb_up_alt_outlined, 'Like'),
                _button(Icons.comment_outlined, 'Comment'),
                _button(Icons.share_outlined, 'Share'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _button(IconData icon, String label) {
    return Expanded(
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(
          icon,
          size: 17,
          color: const Color(0xFF65676B),
        ),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF65676B),
          ),
        ),
      ),
    );
  }
}