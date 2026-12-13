
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Maria Santos',
      'message': 'liked your recent post.',
      'time': '2 minutes ago',
      'image': 'assets/images/profile.jpg',
      'type': 'asset',
    },
    {
      'name': 'John Reyes',
      'message': 'commented on your photo.',
      'time': '10 minutes ago',
      'image': 'https://i.pravatar.cc/100?img=12',
      'type': 'network',
    },
    {
      'name': 'Angela Cruz',
      'message': 'started following you.',
      'time': '1 hour ago',
      'image': '',
      'type': 'empty',
    },
  ];

  Widget buildAvatar(Map<String, String> item) {
    final image = item['image'] ?? '';
    final type = item['type'] ?? '';

    Widget fallback() {
      return const Icon(Icons.person, color: Colors.grey, size: 28);
    }

    if (image.isEmpty || type == 'empty') {
      return fallback();
    }

    if (type == 'network') {
      return ClipOval(
        child: Image.network(
          image,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => fallback(),
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        image,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];

          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey.shade300,
                  child: buildAvatar(item),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: item['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(text: ' ${item['message']}'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['time'] ?? '',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
