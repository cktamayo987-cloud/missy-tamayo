import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: ListView(
        children: [
          // Create Post
          Card(
            margin: EdgeInsets.all(8),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      'assets/images/profile.jpg',
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text("What's on your mind?"),
                  ),
                  Icon(Icons.image, color: Colors.green),
                ],
              ),
            ),
          ),

          // Stories
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                StoryCard(
                  name: 'Your Story',
                  image: 'assets/images/profile.jpg',
                ),
                StoryCard(
                  name: 'Maria',
                  image: 'assets/images/story.jpg',
                ),
                StoryCard(
                  name: 'John',
                  image: 'assets/images/profile.jpg',
                ),
                StoryCard(
                  name: 'Alex',
                  image: 'assets/images/post3.jpg',
                ),
              ],
            ),
          ),

          NewsFeedCard(
            name: 'Missy Mikaela',
            time: 'Just now',
            message: 'Enjoying my day! ❤️',
            likes: '150',
            comments: '25',
            imageUrl: 'assets/images/post.jpg',
            profileUrl: 'assets/images/profile.jpg',
          ),

          NewsFeedCard(
            name: 'Maria Santos',
            time: '2 hours ago',
            message: 'Beautiful view today! 🌸',
            likes: '89',
            comments: '15',
            imageUrl: 'assets/images/post2.jpg',
            profileUrl: 'assets/images/story.jpg',
          ),

          NewsFeedCard(
            name: 'Missy Mikaela',
            time: '4 hours ago',
            message: 'Life is better with good memories!',
            likes: '210',
            comments: '35',
            imageUrl: 'assets/images/post3.jpg',
            profileUrl: 'assets/images/profile.jpg',
          ),
        ],
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  final String name;
  final String image;

  const StoryCard({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95,
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(12),
          ),
        ),
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}



