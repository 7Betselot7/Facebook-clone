import 'package:flutter/material.dart';
import 'package:facebook_clone/data/data.dart'; // Import your data lists


class PostContainer extends StatelessWidget {
  // We'll pass the post content in here later.
  final int index; 

  const PostContainer({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Post is always white
      color: Colors.white, 
      margin: const EdgeInsets.symmetric(vertical: 5.0), // Gap between posts
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Widgets stretch across the screen
        children: [
          // 1. Post Header (Profile Pic, Name, Time, Menu Icon)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ROW for Profile Pic and Name/Time
                _PostHeader(index: index),
                const SizedBox(height: 4.0),
                // Post Text/Caption
                Text(
                  postText[index], // Use the postText list here
                  style: const TextStyle(fontSize: 16.0),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12.0),
          
        // NEW CODE with errorBuilder:
            Image.network(
            postImageUrls[index], 
            height: 250.0,
            fit: BoxFit.cover,
            // Add this block to catch 404s and show a placeholder
            errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                return Container(
                height: 250.0,
                color: Colors.grey[200],
                child: const Center(
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Icon(Icons.broken_image, size: 40.0, color: Colors.grey),
                        SizedBox(height: 8.0),
                        Text('Image not found (404)', style: TextStyle(color: Colors.grey)),
                    ],
                    ),
                ),
                );
            },
            ),

          // 3. Post Footer (Likes/Comments/Share Bar)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: _PostStats(),
          ),
        ],
      ),
    );
  }
}

// --- Sub-Widgets (To keep the main PostContainer clean) ---

// The Header part of the post: Profile Pic, Name, Time
class _PostHeader extends StatelessWidget {
    final int index; // New: Store the index

    const _PostHeader({required this.index}); // New: Accept index

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ... (Avatar code remains the same)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Use the data list here:
              Text(profileNames[index], style: const TextStyle(fontWeight: FontWeight.bold)),

              Row(
                children: [
                  // Simple placeholder time based on index
                  Text('${index + 1}h ago', style: TextStyle(color: Colors.grey[600], fontSize: 12.0)),
                  const SizedBox(width: 5.0),
                  const Icon(Icons.public, color: Colors.grey, size: 12.0),
                ],
              ),
            ],
          ),
        ),
        // Menu Icon on the right
        IconButton(
          icon: const Icon(Icons.more_horiz, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }
}

// The Footer part of the post: Like/Comment/Share buttons
class _PostStats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(height: 10.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _PostButton(
              icon: Icon(Icons.thumb_up_alt_outlined, color: Colors.grey[600], size: 20.0),
              label: 'Like',
              onTap: () => print('Like'),
            ),
            _PostButton(
              icon: Icon(Icons.comment_outlined, color: Colors.grey[600], size: 20.0),
              label: 'Comment',
              onTap: () => print('Comment'),
            ),
            _PostButton(
              icon: Icon(Icons.share_outlined, color: Colors.grey[600], size: 20.0),
              label: 'Share',
              onTap: () => print('Share'),
            ),
          ],
        ),
      ],
    );
  }
}

// Custom Reusable Button for the Footer
class _PostButton extends StatelessWidget {
  final Icon icon;
  final String label;
  final Function onTap;

  const _PostButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.white,
        child: InkWell(
          onTap: () => onTap(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            height: 30.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 4.0),
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}