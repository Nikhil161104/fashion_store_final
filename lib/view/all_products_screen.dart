import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import '../utils/formatters.dart';
import 'product_detail_screen.dart';
import '../widgets/product_image.dart';

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  final Map<String, String> _imageByName = const {
    'Adidas Forum Low':
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60',
    'Nike Air Max':
        'https://images.unsplash.com/photo-1528701800489-20be3c2ea84b?w=800&auto=format&fit=crop&q=60',
    'Puma Trainers':
        'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60',
    'Converse Chuck':
        'https://images.unsplash.com/photo-1519741497674-611481863552?w=800&auto=format&fit=crop&q=60',
    'Vans Old Skool':
        'https://images.unsplash.com/photo-1523986371872-9d3ba2e2f642?w=800&auto=format&fit=crop&q=60',
    'Jordan Retro':
        'https://images.unsplash.com/photo-1543508282-6319a3e2621f?w=800&auto=format&fit=crop&q=60',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, color: AppThemes.darkGray),
        ),
        title: Text(
          'All Products',
          style: AppTextstyles.h3.copyWith(
            color: AppThemes.darkGray,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppThemes.darkGray),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list, color: AppThemes.darkGray),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            final p = _products[index];
            return _buildProductCard(
              name: p['name'] as String,
              price: p['price'] as num,
              color: p['color'] as String,
              imageUrl: _imageByName[p['name'] as String] ?? _fallback,
              onTap: () => Get.to(() => const ProductDetailScreen()),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String name,
    required num price,
    required String color,
    required String imageUrl,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: ProductImage(
                      imageUrl: imageUrl,
                      width: double.infinity,
                      height: 120,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextstyles.bodyMedium.copyWith(
                        color: AppThemes.darkGray,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      CurrencyFormatter.formatInr(price),
                      style: AppTextstyles.h3.copyWith(
                        color: AppThemes.primaryOrange,
                        fontWeight: FontWeight.w700,
                      ),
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

  static const String _fallback =
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60';

  final List<Map<String, Object>> _products = [
    {'name': 'Adidas Forum Low', 'price': 699, 'color': 'Black'},
    {'name': 'Nike Air Max', 'price': 119, 'color': 'Red'},
    {'name': 'Puma Trainers', 'price': 749, 'color': 'White'},
    {'name': 'Converse Chuck', 'price': 599, 'color': 'White'},
    {'name': 'Vans Old Skool', 'price': 599, 'color': 'Black'},
    {'name': 'Jordan Retro', 'price': 1999, 'color': 'Red'},
  ];
}
