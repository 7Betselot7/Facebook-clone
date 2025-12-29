import 'package:flutter/material.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.arrow_back_ios, size: 20),
                const Text("Marketplace", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Spacer(),
                const Icon(Icons.person, size: 28),
                const SizedBox(width: 15),
                const Icon(Icons.search, size: 28),
              ],
            ),
          ),
          // Actions bar
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildMarketAction(Icons.person, "Inbox"),
                _buildMarketAction(Icons.sell, "Sell"),
                _buildMarketAction(Icons.category, "Categories"),
                _buildMarketAction(Icons.search, "Search"),
              ],
            ),
          ),
          const Divider(),
          // Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(10),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              children: [
                _buildMarketItem("ETB1,800", "Quality Clothes", "Wereda 18, Addis Ababa", "https://i.pravatar.cc/150?u=a"),
                _buildMarketItem("ETB4,000", "Kids clothing", "Wereda 18, Addis Ababa", "https://i.pravatar.cc/150?u=b"),
                _buildMarketItem("ETB650", "Whitening Mousse", "Wereda 24, Addis Ababa", "https://i.pravatar.cc/150?u=c"),
                _buildMarketItem("ETB1,400", "Milano Wedding Ring", "Wereda 18, Addis Ababa", "https://i.pravatar.cc/150?u=d"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMarketAction(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
      child: Row(children: [Icon(icon, size: 18), const SizedBox(width: 5), Text(label, style: const TextStyle(fontWeight: FontWeight.bold))]),
    );
  }

  Widget _buildMarketItem(String price, String title, String location, String img) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(img, fit: BoxFit.cover, width: double.infinity))),
        const SizedBox(height: 5),
        Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        Text(location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}