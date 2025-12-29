import 'package:flutter/material.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header with Search
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.arrow_back_ios, size: 20),
                const Text("Friends", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Spacer(),
                const Icon(Icons.search, size: 28),
              ],
            ),
          ),
          // Chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _buildChip("Suggestions"),
                const SizedBox(width: 10),
                _buildChip("Your friends"),
              ],
            ),
          ),
          const Divider(),
          // Request list
          Expanded(
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Text("Friend requests (15)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Spacer(),
                      Text("See all", style: TextStyle(color: Colors.blue)),
                    ],
                  ),
                ),
                _buildFriendRequest("የተዋህዶ ልጅ", "4y", "https://i.pravatar.cc/150?u=1"),
                _buildFriendRequest("ሀፍታም ልጅለም", "4y", "https://i.pravatar.cc/150?u=2"),
                _buildFriendRequest("Yemirach Worku", "8y", "https://i.pravatar.cc/150?u=3"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildFriendRequest(String name, String time, String img) {
    return ListTile(
      leading: CircleAvatar(radius: 45, backgroundImage: NetworkImage(img)),
      title: Row(children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), const Spacer(), Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12))]),
      subtitle: Row(
        children: [
          Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), child: const Text("Confirm", style: TextStyle(color: Colors.white)))),
          const SizedBox(width: 8),
          Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]), child: const Text("Delete", style: TextStyle(color: Colors.black)))),
        ],
      ),
    );
  }
}