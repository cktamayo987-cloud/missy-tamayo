
import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Cover Photo
                  SizedBox(
                    height: 110,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/story.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.blueGrey,
                          child: const Icon(Icons.image, size: 40),
                        );
                      },
                    ),
                  ),

                  // Profile Picture
                  Transform.translate(
                    offset: const Offset(0, -30),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 39,
                          backgroundColor: Colors.white,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/profile.jpg',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.person,
                                  size: 40,
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Profile Name
                        const Text(
                          'Missy Tamayo',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Followers and Following
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '1.2K',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Followers',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                            SizedBox(width: 35),
                            Column(
                              children: [
                                Text(
                                  '350',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Following',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Profile Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomButton(
                              text: 'Edit Profile',
                              icon: Icons.edit,
                              onPressed: () {},
                            ),
                            const SizedBox(width: 8),
                            CustomButton(
                              text: 'Add Story',
                              icon: Icons.add,
                              backgroundColor: Colors.grey,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Small spacing
                  const SizedBox(height: 0),
                ],
              ),
            ),

            // Fixed Tabs
            SliverPersistentHeader(
              pinned: true,
              delegate: ProfileTabHeader(),
            ),
          ];
        },

        // Tab Contents
        body: TabBarView(
          children: [
            // POSTS TAB
            ListView(
              padding: const EdgeInsets.only(top: 5, bottom: 10),
              children: const [
                PostCard(
                  userName: 'Missy Tamayo',
                  postContent: 'Welcome to my profile!',
                  numOfLikes: 150,
                  date: 'Just now',
                  hasImage: true,
                  imageAsset: 'assets/images/story.jpg',
                ),
                PostCard(
                  userName: 'Missy Tamayo',
                  postContent: 'Creating beautiful memories!',
                  numOfLikes: 89,
                  date: 'Yesterday',
                  hasImage: true,
                  imageAsset: 'assets/images/profile.jpg',
                ),
              ],
            ),

            // ABOUT TAB
            ListView(
              padding: const EdgeInsets.all(12),
              children: const [
                Text(
                  'About Me',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.school),
                  title: Text('Education'),
                  subtitle: Text('College Student'),
                ),
                ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('Location'),
                  subtitle: Text('Philippines'),
                ),
                ListTile(
                  leading: Icon(Icons.favorite),
                  title: Text('Interests'),
                  subtitle: Text('Music, Travel, Photography'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                  subtitle: Text('Welcome to my Facebook profile!'),
                ),
              ],
            ),

            // PHOTOS TAB
            GridView.builder(
              padding: const EdgeInsets.all(4),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                final photos = [
                  'assets/images/profile.jpg',
                  'assets/images/story.jpg',
                  'assets/images/profile.jpg',
                  'assets/images/story.jpg',
                  'assets/images/profile.jpg',
                  'assets/images/story.jpg',
                ];

                return Image.asset(
                  photos[index],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: const Icon(
                        Icons.image_not_supported,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileTabHeader extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: const TabBar(
        labelColor: Color(0xFF1877F2),
        unselectedLabelColor: Colors.grey,
        indicatorColor: Color(0xFF1877F2),
        tabs: [
          Tab(text: 'Posts'),
          Tab(text: 'About'),
          Tab(text: 'Photos'),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant ProfileTabHeader oldDelegate) {
    return false;
  }
}
