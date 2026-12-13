
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? imageAsset;
  final String? imageUrl;
  final String? profileImage;
  final String? profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.imageAsset,
    this.imageUrl,
    this.profileImage,
    this.profileImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 6,
      ),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User information
            Row(
              children: [
                _profileAvatar(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        date,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            const SizedBox(height: 12),

            // Post content
            Text(
              postContent,
              style: const TextStyle(fontSize: 14),
            ),

            // Post image
            if (hasImage) ...[
              const SizedBox(height: 12),
              _postImage(),
            ],

            const SizedBox(height: 12),
            const Divider(height: 1),

            // Like count
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.thumb_up,
                    size: 16,
                    color: Color(0xFF1877F2),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$numOfLikes',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _actionButton(Icons.thumb_up_alt_outlined, 'Like'),
                _actionButton(Icons.mode_comment_outlined, 'Comment'),
                _actionButton(Icons.share_outlined, 'Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileAvatar() {
    if (profileImageUrl != null &&
        profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: 22,
        backgroundColor: Colors.grey.shade200,
        child: ClipOval(
          child: Image.network(
            profileImageUrl!,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.person);
            },
          ),
        ),
      );
    }

    if (profileImage != null && profileImage!.isNotEmpty) {
      return CircleAvatar(
        radius: 22,
        backgroundImage: AssetImage(profileImage!),
        onBackgroundImageError: (_, __) {},
      );
    }

    return const CircleAvatar(
      radius: 22,
      child: Icon(Icons.person),
    );
  }

  Widget _postImage() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrl!,
          width: double.infinity,
          height: 220,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _imageFallback();
          },
        ),
      );
    }

    if (imageAsset != null && imageAsset!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imageAsset!,
          width: double.infinity,
          height: 220,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _imageFallback();
          },
        ),
      );
    }

    return _imageFallback();
  }

  Widget _imageFallback() {
    return Container(
      height: 180,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.image_not_supported,
        size: 40,
        color: Colors.grey,
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18, color: Colors.grey.shade700),
      label: Text(
        label,
        style: TextStyle(
          color: Colors.grey.shade700,
          fontSize: 12,
        ),
      ),
    );
  }
}
