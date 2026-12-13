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
          Card(
            margin: const EdgeInsets.all(8),
            child: const Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                  SizedBox(width: 10),
                  Expanded(child: Text("What's on your mind?")),
                  Icon(Icons.image, color: Colors.green),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                StoryCard(name: 'Your Story', image: 'assets/images/profile.jpg'),
                StoryCard(name: 'Maria', image: 'assets/images/story.jpg'),
                StoryCard(name: 'John', image: 'assets/images/profile.jpg'),
                StoryCard(name: 'Alex', image: 'assets/images/post3.jpg'),
              ],
            ),
          ),
          NewsFeedCard(
            userName: 'Missy Mikaela',
            postContent: 'Enjoying my day!',
            numOfLikes: 150,
            date: 'Just now',
            hasImage: true,
            imageAsset: 'assets/images/post.jpg',
          ),
          NewsFeedCard(
            userName: 'Maria Santos',
            postContent: 'Beautiful view today!',
            numOfLikes: 89,
            date: '2 hours ago',
            hasImage: true,
            imageAsset: 'assets/images/post2.jpg',
          ),
          NewsFeedCard(
            userName: 'Missy Mikaela',
            postContent: 'Life is better with good memories!',
            numOfLikes: 210,
            date: '4 hours ago',
            hasImage: true,
            imageAsset: 'assets/images/post3.jpg',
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
          image: AssetImage(image),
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
