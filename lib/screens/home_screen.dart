import 'package:flutter/material.dart';
import 'package:social_media_app/screens/profile_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainFeedScreen();
  }
}

class UserModel {
  final String name;
  final String avatar;
  final String postImage;

  UserModel({
    required this.name,
    required this.avatar,
    required this.postImage,
  });
}

class MainFeedScreen extends StatefulWidget {
  const MainFeedScreen({super.key});

  @override
  State<MainFeedScreen> createState() => _MainFeedScreenState();
}

class _MainFeedScreenState extends State<MainFeedScreen> {
  int _selectedIndex = 0;
  int _selectedCategory = 0;

  final List<UserModel> users = [
    UserModel(
      name: "John Doe",
      avatar: "https://api.dicebear.com/7.x/avataaars/png?seed=John",
      postImage: "https://picsum.photos/seed/post1/500/300",
    ),
    UserModel(
      name: "Jane Smith",
      avatar: "https://api.dicebear.com/7.x/avataaars/png?seed=Jane",
      postImage: "https://picsum.photos/seed/post2/500/300",
    ),
    UserModel(
      name: "Alex Rivera",
      avatar: "https://api.dicebear.com/7.x/avataaars/png?seed=Alex",
      postImage: "https://picsum.photos/seed/post3/500/300",
    ),
    UserModel(
      name: "Sarah Chen",
      avatar: "https://api.dicebear.com/7.x/avataaars/png?seed=Sarah",
      postImage: "https://picsum.photos/seed/post4/500/300",
    ),
    UserModel(
      name: "Mike Ross",
      avatar: "https://api.dicebear.com/7.x/avataaars/png?seed=Mike",
      postImage: "https://picsum.photos/seed/post5/500/300",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 72,
            padding: const EdgeInsets.only(top: 40),
            color: const Color(0xFF1E1F22),
            child: Column(
              children: [
                _buildDiscordServerIcon(0, icon: Icons.home_filled), // Stay on home
                _buildDiscordServerIcon(1, icon: Icons.person, onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                }),
                _buildDiscordServerIcon(2, icon: Icons.search),
                _buildDiscordServerIcon(3, icon: Icons.movie_outlined),
                _buildDiscordServerIcon(4, icon: Icons.notifications_none),
                const Divider(indent: 20, endIndent: 20, color: Colors.white10),
                _buildDiscordServerIcon(5, icon: Icons.add),

                ...users.asMap().entries.map((entry) {
                  int index = entry.key;
                  UserModel user = entry.value;
                  return _buildDiscordServerIcon(index + 6, imageUrl: user.avatar, onTap: () {
                    // Navigate to profile for specific users too
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                  });
                }).toList(),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(20)),
                child: Scaffold(
                  backgroundColor: Colors.black,
                  appBar: AppBar(
                    leading:
                    IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
                    backgroundColor: Colors.black.withOpacity(0.8),
                    elevation: 0,
                    title: const Text("Home", style: TextStyle(fontWeight: FontWeight.bold)),
                    centerTitle: true,
                  ),
                  body: RefreshIndicator(
                    onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
                    child: ListView(
                      children: [
                        _buildStorySection(),
                        const Divider(color: Colors.white12, height: 1),
                        _buildFeedSection(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscordServerIcon(int index, {IconData? icon, String? imageUrl, VoidCallback? onTap}) {
    bool isSelected = _selectedCategory == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = index);
        if (onTap != null) onTap(); // Execute navigation if provided
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 8),
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5865F2) : const Color(0xFF313338),
          borderRadius: BorderRadius.circular(isSelected ? 14 : 24),
          image: imageUrl != null
              ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)
              : null,
        ),
        child: icon != null
            ? Icon(icon, color: isSelected ? Colors.white : Colors.grey)
            : null,
      ),
    );
  }

  Widget _buildStorySection() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: users.length + 1,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xFF2B2D31),
                        child: CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=myself'),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF5865F2),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          child: const Icon(Icons.add, size: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Your Story",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Otherwise, show the regular users (adjusted index by -1)
          final user = users[index - 1];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.purple, Colors.orange],
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.black,
                    child: CircleAvatar(
                      radius: 26,
                      backgroundImage: NetworkImage(user.avatar),
                    ),
                  ),
                ),
                Text(
                  user.name,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeedSection() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: users.length,
      separatorBuilder: (context, index) =>
      const Divider(color: Colors.white10),
      itemBuilder: (context, index) {
        final user = users[index];

        return Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(user.avatar),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${user.name}  •",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "This UI blends Discord's sidebar, Instagram's stories, and X's feed layout.",
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(user.postImage),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.chat_bubble_outline,
                            size: 18, color: Colors.grey),
                        Icon(Icons.repeat,
                            size: 18, color: Colors.grey),
                        Icon(Icons.favorite_border,
                            size: 18, color: Colors.grey),
                        Icon(Icons.share_outlined,
                            size: 18, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}