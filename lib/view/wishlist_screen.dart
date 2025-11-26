import 'package:flutter/material.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final List<Map<String, dynamic>> _items = [
    {'title': 'Nike AirMax', 'price': 99.0, 'image': 'assets/images/shoes2.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        title: const Text('My Wishlist'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.search, color: AppThemes.darkGray))],
      ),
      body: _items.isEmpty
          ? const Center(child: Text('No items yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final p = _items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          p['image'],
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(width: 64, height: 64, color: AppThemes.darkGray, child: const Icon(Icons.image, color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['title'], style: AppTextstyles.bodyMedium.copyWith(color: AppThemes.darkGray, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text('\$${p['price'].toStringAsFixed(0)}', style: AppTextstyles.bodySmall.copyWith(color: AppThemes.primaryOrange, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => _items.removeAt(index));
                        },
                        icon: const Icon(Icons.delete_outline, color: AppThemes.lightGray),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}
