import 'package:flutter/material.dart';

class CreatePostContainer extends StatelessWidget {
  const CreatePostContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 0.0),
      color: Colors.white, // Ensure the container is white
      child: Column(
        children: [
          // Top Row: Avatar and Text Field
          Row(
            children: [
              // Placeholder for Profile Avatar
              const CircleAvatar(
                radius: 20.0,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 8.0),
              // Expanded Text Field
              const Expanded(
                child: TextField(
                  decoration: InputDecoration.collapsed(
                    hintText: "What's on your mind?",
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 10.0, thickness: 0.5), // Thin line divider
          
          // Bottom Row: Live, Photo, Room Buttons
          SizedBox(
            height: 40.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _PostOptionButton(
                  icon: Icons.video_call,
                  color: Colors.red,
                  label: 'Live',
                  onTap: () => print('Live'),
                ),
                const VerticalDivider(thickness: 1, indent: 8, endIndent: 8), // Vertical divider
                _PostOptionButton(
                  icon: Icons.photo_library,
                  color: Colors.green,
                  label: 'Photo',
                  onTap: () => print('Photo'),
                ),
                const VerticalDivider(thickness: 1, indent: 8, endIndent: 8),
                _PostOptionButton(
                  icon: Icons.video_call_sharp,
                  color: Colors.purple,
                  label: 'Room',
                  onTap: () => print('Room'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable button widget for the bottom row
class _PostOptionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final Function onTap;

  const _PostOptionButton({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () => onTap(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 4.0),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}