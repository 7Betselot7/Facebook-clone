import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:facebook_clone/screens/nav_screen.dart';

class HomeScreen extends StatelessWidget {
  final User? user;
  const HomeScreen({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: ListView(
        // The vertical ScrollPhysics makes it feel smooth on mobile
        physics: const AlwaysScrollableScrollPhysics(), 
        children: [
          // 1. "What's on your mind" Section
          _buildPostInputArea(),

          const SizedBox(height: 10),

          // 2. STORIES SECTION (Horizontal Scroll)
          _buildStoriesSection(),

          const SizedBox(height: 10),

          // 3. THE FEED (Vertical Scroll)
          // We add many posts here so you can scroll down!
          _buildPostCard("Abebe Bikila", "1h", "Training for the next marathon! 🏃‍♂️", "https://i.pravatar.cc/150?u=abe"),
          _buildPostCard("Ethiopian Airlines", "3h", "New destination added to our map! ✈️", "https://i.pravatar.cc/150?u=eth"),
          _buildPostCard("መርካቶ ገበያ", "5h", "Special discounts on electronics this week. 📱", "https://i.pravatar.cc/150?u=merk"),
          _buildPostCard("Betse Developer", "12h", "Building a Facebook clone with Flutter is fun! 💻", "https://i.pravatar.cc/150?u=dev"),
          _buildPostCard("Habesha Food", "1d", "Who wants some Doro Wat today? 🍲", "https://i.pravatar.cc/150?u=food"),
          _buildPostCard("Football News", "2d", "Match highlights from last night's game.", "https://i.pravatar.cc/150?u=ball"),
          
          // Extra padding at the bottom
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // --- WIDGET HELPER METHODS ---

Widget _buildPostInputArea() {
  return Container(
    color: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    child: Row(
      children: [
        // FIXED: Using the helper function to fetch the profile pic
        CircleAvatar(
          radius: 20, 
          backgroundImage: NetworkImage(getProfilePic(user)),
          backgroundColor: Colors.grey[200], // Shows grey while loading
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            "What's on your mind?", 
            style: TextStyle(fontSize: 16, color: Colors.black54)
          )
        ),
        // ... rest of your icons (Photo, etc.)
      ],
    ),
  );
}

Widget _buildStoriesSection() {
  return Container(
    height: 200,
    color: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      children: [
        _buildCreateStoryCard(), // This is YOU
        _buildStoryCard("Martha E.", "https://i.pravatar.cc/150?u=1"),
        _buildStoryCard("Meski M.", "https://i.pravatar.cc/150?u=2"),
        _buildStoryCard("Abebe K.", "https://i.pravatar.cc/150?u=3"),
        _buildStoryCard("Almaz Z.", "https://i.pravatar.cc/150?u=4"),
        _buildStoryCard("Bekele B.", "https://i.pravatar.cc/150?u=5"),
      ],
    ),
  );
}

  Widget _buildCreateStoryCard() {
  return Container(
    width: 110,
    margin: const EdgeInsets.symmetric(horizontal: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey[300]!),
    ),
    child: Column(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              // USE THE FUNCTION HERE
              getProfilePic(user), 
              fit: BoxFit.cover,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text("Create story", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ),
      ],
    ),
  );
}

  Widget _buildStoryCard(String name, String img) {
    return Container(
      width: 110,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
          ),
        ),
        padding: const EdgeInsets.all(8),
        alignment: Alignment.bottomLeft,
        child: Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
      ),
    );
  }

  Widget _buildPostCard(String name, String time, String text, String img) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: NetworkImage(img)),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("$time · 🌐", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz),
            ],
          ),
          const SizedBox(height: 10),
          Text(text, style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 10),
          // Placeholder for a post image
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
            ),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPostAction(Icons.thumb_up_outlined, "Like"),
              _buildPostAction(Icons.comment_outlined, "Comment"),
              _buildPostAction(Icons.share_outlined, "Share"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPostAction(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 5),
        Text(label, style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }
}