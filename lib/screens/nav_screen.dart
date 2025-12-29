import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'friends_screen.dart'; // Make sure this file exists
import 'marketplace_screen.dart'; // Make sure this file exists

class NavScreen extends StatefulWidget {
  final User? user;
  const NavScreen({super.key, this.user});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

// This helper handles the profile picture better
String getProfilePic(User? user) {
  if (user == null) return 'https://example.com/placeholder.png';
  
  // Try to get the photo from the provider directly if the main object is empty
  if (user.photoURL != null) return user.photoURL!;
  
  for (final profile in user.providerData) {
    if (profile.photoURL != null) return profile.photoURL!;
  }
  
  return 'https://ui-avatars.com/api/?name=${user.displayName ?? "User"}&background=random';
}

class _NavScreenState extends State<NavScreen> {
  int _selectedIndex = 0;

  // 1. Updated to 5 Screens (Removed Watch)
  List<Widget> get _screens => [
        HomeScreen(user: widget.user),
        const FriendsScreen(),
        const MarketplaceScreen(),
        const Scaffold(body: Center(child: Text('Notifications'))),
        const Scaffold(body: Center(child: Text('Menu'))),
      ];

  // 2. Updated to 5 Icons
  final List<IconData> _icons = const [
    Icons.home,
    Icons.people_alt_outlined,
    Icons.storefront_outlined,
    Icons.notifications_none_outlined,
    Icons.menu,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _icons.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'facebook',
            style: TextStyle(
              color: Color(0xFF1877f2),
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: -1.2,
            ),
          ),
          actions: [
            // Top Right Icons: Plus, Search, Menu
            _buildTopAction(Icons.add_circle),
            _buildTopAction(Icons.search),
            _buildTopAction(Icons.menu),
            const SizedBox(width: 10),
          ],
          bottom: TabBar(
            onTap: (index) => setState(() => _selectedIndex = index),
            indicatorColor: const Color(0xFF1877f2),
            indicatorWeight: 3.0,
            tabs: _icons.asMap().map((i, e) => MapEntry(i, Tab(
              icon: Icon(
                e, 
                color: i == _selectedIndex ? const Color(0xFF1877f2) : Colors.black54, 
                size: 28.0
              ),
            ))).values.toList(),
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(), // Keeps swiping from breaking tabs
          children: _screens,
        ),
      ),
    );
  }

  Widget _buildTopAction(IconData icon) {
    return Container(
      margin: const EdgeInsets.all(6.0),
      decoration: BoxDecoration(color: Colors.grey[200], shape: BoxShape.circle),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 20),
        onPressed: () {},
      ),
    );
  }
}