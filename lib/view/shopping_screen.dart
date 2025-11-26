import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import '../utils/formatters.dart';
import 'product_detail_screen.dart';
import '../widgets/product_image.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Shoes', 'Shirts', 'Pants'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Shopping',
          style: AppTextstyles.h3.copyWith(
            color: AppThemes.darkGray,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.search, color: AppThemes.darkGray),
          ),
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.tune, color: AppThemes.darkGray),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildChips(),
          const SizedBox(height: 16),
          _buildShoppingList(),
        ],
      ),
    );
  }

  Widget _buildChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final selected = _selectedFilter == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppThemes.primaryOrange : Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                _filters[index],
                style: AppTextstyles.bodySmall.copyWith(
                  color: selected ? Colors.white : AppThemes.darkGray,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: _filters.length,
      ),
    );
  }

  Widget _buildShoppingList() {
    final items = [
      {'title': 'Adidas Forum Low', 'price': 6999.0, 'image': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60'},
      {'title': 'Nike Air Max', 'price': 11999.0, 'image': 'https://images.unsplash.com/photo-1528701800489-20be3c2ea84b?w=800&auto=format&fit=crop&q=60'},
      {'title': 'Puma Trainers', 'price': 7499.0, 'image': 'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60'},
      {'title': 'Under Armour', 'price': 6999.0, 'image': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60'},
    ];

    return Column(
      children: items.map((p) => _shoppingCard(p)).toList(),
    );
  }

  Widget _shoppingCard(Map<String, dynamic> p) {
    return GestureDetector(
      onTap: () => Get.to(() => const ProductDetailScreen()),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: ProductImage(
                imageUrl: p['image'] as String,
                width: 120,
                height: 100,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['title'] as String,
                      style: AppTextstyles.bodyMedium.copyWith(
                        color: AppThemes.darkGray,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sneakers',
                      style: AppTextstyles.bodySmall.copyWith(
                        color: AppThemes.lightGray,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          CurrencyFormatter.formatInr(p['price'] as num),
                          style: AppTextstyles.h3.copyWith(
                            color: AppThemes.primaryOrange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Icon(Icons.add_shopping_cart_outlined, color: AppThemes.lightGray),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
