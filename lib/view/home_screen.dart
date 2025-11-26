import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import 'product_detail_screen.dart';
import 'all_products_screen.dart';
import 'notifications_screen.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import '../widgets/product_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['All', 'Men', 'Women', 'Girls'];
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 24),
              if (_isSearching) ...[
                _buildSearchResults(),
              ] else ...[
                _buildCategories(),
                const SizedBox(height: 24),
                _buildSpecialSaleBanner(),
                const SizedBox(height: 24),
                _buildPopularProducts(),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Get.to(() => const AccountScreen()),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppThemes.primaryOrange,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 24),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello Alex',
                  style: AppTextstyles.h3.copyWith(
                    color: AppThemes.darkGray,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Good Morning!',
                  style: AppTextstyles.bodySmall.copyWith(
                    color: AppThemes.lightGray,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () => Get.to(() => const NotificationsScreen()),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppThemes.darkGray,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => Get.to(() => const CartScreen()),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  color: AppThemes.darkGray,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
          const Icon(Icons.search, color: AppThemes.lightGray, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: AppTextstyles.bodyMedium.copyWith(
                  color: AppThemes.lightGray,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          const Icon(Icons.tune, color: AppThemes.lightGray, size: 20),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedCategoryIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategoryIndex = index;
                  });
                  if (index > 0) {
                    // Don't show products for "All"
                    _showCategoryProducts(_categories[index]);
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppThemes.primaryOrange : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? AppThemes.primaryOrange
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isSelected)
                        const Icon(Icons.check, color: Colors.white, size: 16),
                      if (isSelected) const SizedBox(width: 4),
                      Text(
                        _categories[index],
                        style: AppTextstyles.bodyMedium.copyWith(
                          color: isSelected ? Colors.white : AppThemes.darkGray,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialSaleBanner() {
    return Container(
      width: double.infinity,
      height: 140,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B35), Color(0xFFE55A2B)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppThemes.primaryOrange.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get Your',
                    style: AppTextstyles.bodyMedium.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Special Sale',
                    style: AppTextstyles.h1.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Up to 40%',
                    style: AppTextstyles.bodyLarge.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => Get.to(() => const AllProductsScreen()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppThemes.primaryOrange,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: Text(
                'Shop Now',
                style: AppTextstyles.buttonMedium.copyWith(
                  color: AppThemes.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchResults = _performSearch(query);
    });
  }

  List<Map<String, dynamic>> _performSearch(String query) {
    // All available products for search
    final allProducts = [
      // Men's products
      {
        'name': 'Men\'s Sneakers',
        'category': 'Footwear',
        'price': 89.00,
        'originalPrice': 169.00,
        'discount': '67% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60',
        'gender': 'Men',
      },
      {
        'name': 'Men\'s Watch',
        'category': 'Accessories',
        'price': 88.00,
        'originalPrice': 189.00,
        'discount': '47% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60',
        'gender': 'Men',
      },
      {
        'name': 'Men\'s Jacket',
        'category': 'Clothing',
        'price': 69.00,
        'originalPrice': 109.00,
        'discount': '37% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1551028719-001c4c5f5dbf?w=800&auto=format&fit=crop&q=60',
        'gender': 'Men',
      },
      {
        'name': 'Men\'s Shoes',
        'category': 'Footwear',
        'price': 88.00,
        'originalPrice': 149.00,
        'discount': '41% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60',
        'gender': 'Men',
      },
      // Women's products
      {
        'name': 'Women\'s Handbag',
        'category': 'Accessories',
        'price': 79.00,
        'originalPrice': 159.00,
        'discount': '50% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&auto=format&fit=crop&q=60',
        'gender': 'Women',
      },
      {
        'name': 'Women\'s Dress',
        'category': 'Clothing',
        'price': 65.00,
        'originalPrice': 129.00,
        'discount': '50% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=800&auto=format&fit=crop&q=60',
        'gender': 'Women',
      },
      {
        'name': 'Women\'s Shoes',
        'category': 'Footwear',
        'price': 75.00,
        'originalPrice': 139.00,
        'discount': '46% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=800&auto=format&fit=crop&q=60',
        'gender': 'Women',
      },
      {
        'name': 'Women\'s Jewelry',
        'category': 'Accessories',
        'price': 45.00,
        'originalPrice': 89.00,
        'discount': '49% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=800&auto=format&fit=crop&q=60',
        'gender': 'Women',
      },
      // Girls' products
      {
        'name': 'Girls\' Backpack',
        'category': 'Accessories',
        'price': 39.00,
        'originalPrice': 79.00,
        'discount': '51% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&auto=format&fit=crop&q=60',
        'gender': 'Girls',
      },
      {
        'name': 'Girls\' Dress',
        'category': 'Clothing',
        'price': 35.00,
        'originalPrice': 69.00,
        'discount': '49% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=800&auto=format&fit=crop&q=60',
        'gender': 'Girls',
      },
      {
        'name': 'Girls\' Shoes',
        'category': 'Footwear',
        'price': 42.00,
        'originalPrice': 89.00,
        'discount': '53% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=800&auto=format&fit=crop&q=60',
        'gender': 'Girls',
      },
      {
        'name': 'Girls\' Watch',
        'category': 'Accessories',
        'price': 28.00,
        'originalPrice': 59.00,
        'discount': '53% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60',
        'gender': 'Girls',
      },
      // Popular products
      {
        'name': 'Shoes',
        'category': 'Footwear',
        'price': 89.00,
        'originalPrice': 169.00,
        'discount': '67% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60',
        'gender': 'Unisex',
      },
      {
        'name': 'Laptop',
        'category': 'Electronics',
        'price': 88.00,
        'originalPrice': 189.00,
        'discount': '47% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800&auto=format&fit=crop&q=60',
        'gender': 'Unisex',
      },
      {
        'name': 'Jordan Shoes',
        'category': 'Footwear',
        'price': 69.00,
        'originalPrice': 109.00,
        'discount': '37% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1543508282-6319a3e2621f?w=800&auto=format&fit=crop&q=60',
        'gender': 'Unisex',
      },
      {
        'name': 'Puma Shoes',
        'category': 'Electronics',
        'price': 88.00,
        'originalPrice': 149.00,
        'discount': '41% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60',
        'gender': 'Unisex',
      },
    ];

    return allProducts.where((product) {
      final name = product['name'].toString().toLowerCase();
      final category = product['category'].toString().toLowerCase();
      final gender = product['gender'].toString().toLowerCase();
      final searchQuery = query.toLowerCase();

      return name.contains(searchQuery) ||
          category.contains(searchQuery) ||
          gender.contains(searchQuery);
    }).toList();
  }

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Icon(Icons.search_off, size: 64, color: AppThemes.lightGray),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: AppTextstyles.h3.copyWith(color: AppThemes.darkGray),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: AppTextstyles.bodyMedium.copyWith(
                color: AppThemes.lightGray,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Search Results (${_searchResults.length})',
          style: AppTextstyles.h2.copyWith(
            color: AppThemes.darkGray,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _searchResults.length,
          itemBuilder: (context, index) {
            final product = _searchResults[index];
            return _buildProductCard(
              name: product['name'] as String,
              category: product['category'] as String,
              price: product['price'] as double,
              originalPrice: product['originalPrice'] as double,
              discount: product['discount'] as String,
              imageUrl: product['imageUrl'] as String,
            );
          },
        ),
      ],
    );
  }

  Widget _buildPopularProducts() {
    final products = [
      {
        'name': 'Shoes',
        'category': 'Footwear',
        'price': 89.00,
        'originalPrice': 169.00,
        'discount': '67% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60',
      },
      {
        'name': 'Laptop',
        'category': 'Electronics',
        'price': 88.00,
        'originalPrice': 189.00,
        'discount': '47% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800&auto=format&fit=crop&q=60',
      },
      {
        'name': 'Jordan Shoes',
        'category': 'Footwear',
        'price': 69.00,
        'originalPrice': 109.00,
        'discount': '37% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1543508282-6319a3e2621f?w=800&auto=format&fit=crop&q=60',
      },
      {
        'name': 'Puma Shoes',
        'category': 'Electronics',
        'price': 88.00,
        'originalPrice': 149.00,
        'discount': '41% OFF',
        'imageUrl':
            'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Popular Product',
              style: AppTextstyles.h2.copyWith(
                color: AppThemes.darkGray,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () => Get.to(() => const AllProductsScreen()),
              child: Text(
                'See All',
                style: AppTextstyles.buttonSmall.copyWith(
                  color: AppThemes.primaryOrange,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return _buildProductCard(
              name: product['name'] as String,
              category: product['category'] as String,
              price: product['price'] as double,
              originalPrice: product['originalPrice'] as double,
              discount: product['discount'] as String,
              imageUrl: product['imageUrl'] as String,
            );
          },
        ),
      ],
    );
  }

  void _showCategoryProducts(String categoryName) {
    // Sample products for each category
    final Map<String, List<Map<String, dynamic>>> categoryProducts = {
      'Men': [
        {
          'name': 'Men\'s Sneakers',
          'category': 'Footwear',
          'price': 89.00,
          'originalPrice': 169.00,
          'discount': '67% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Men\'s Watch',
          'category': 'Accessories',
          'price': 88.00,
          'originalPrice': 189.00,
          'discount': '47% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Men\'s Jacket',
          'category': 'Clothing',
          'price': 69.00,
          'originalPrice': 109.00,
          'discount': '37% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1551028719-001c4c5f5dbf?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Men\'s Shoes',
          'category': 'Footwear',
          'price': 88.00,
          'originalPrice': 149.00,
          'discount': '41% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=800&auto=format&fit=crop&q=60',
        },
      ],
      'Women': [
        {
          'name': 'Women\'s Handbag',
          'category': 'Accessories',
          'price': 79.00,
          'originalPrice': 159.00,
          'discount': '50% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Women\'s Dress',
          'category': 'Clothing',
          'price': 65.00,
          'originalPrice': 129.00,
          'discount': '50% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Women\'s Shoes',
          'category': 'Footwear',
          'price': 75.00,
          'originalPrice': 139.00,
          'discount': '46% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Women\'s Jewelry',
          'category': 'Accessories',
          'price': 45.00,
          'originalPrice': 89.00,
          'discount': '49% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=800&auto=format&fit=crop&q=60',
        },
      ],
      'Girls': [
        {
          'name': 'Girls\' Backpack',
          'category': 'Accessories',
          'price': 39.00,
          'originalPrice': 79.00,
          'discount': '51% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Girls\' Dress',
          'category': 'Clothing',
          'price': 35.00,
          'originalPrice': 69.00,
          'discount': '49% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Girls\' Shoes',
          'category': 'Footwear',
          'price': 42.00,
          'originalPrice': 89.00,
          'discount': '53% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=800&auto=format&fit=crop&q=60',
        },
        {
          'name': 'Girls\' Watch',
          'category': 'Accessories',
          'price': 28.00,
          'originalPrice': 59.00,
          'discount': '53% OFF',
          'imageUrl':
              'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60',
        },
      ],
    };

    final products = categoryProducts[categoryName] ?? [];

    Get.to(
      () => Scaffold(
        appBar: AppBar(
          title: Text('$categoryName Products'),
          backgroundColor: AppThemes.primaryOrange,
          foregroundColor: Colors.white,
        ),
        body: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return _buildProductCard(
              name: product['name'] as String,
              category: product['category'] as String,
              price: product['price'] as double,
              originalPrice: product['originalPrice'] as double,
              discount: product['discount'] as String,
              imageUrl: product['imageUrl'] as String,
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String name,
    required String category,
    required double price,
    required double originalPrice,
    required String discount,
    required String imageUrl,
  }) {
    return GestureDetector(
      onTap: () => Get.to(() => const ProductDetailScreen()),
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
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Container(
                      height: 180,
                      width: double.infinity,
                      color: const Color(0xFFF8F9FA),
                      child: ProductImage(
                        imageUrl: imageUrl,
                        width: double.infinity,
                        height: 180,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppThemes.primaryOrange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        discount,
                        style: AppTextstyles.buttonSmall.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => Get.to(() => const WishlistScreen()),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.favorite_border,
                          size: 16,
                          color: AppThemes.lightGray,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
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
                    const SizedBox(height: 2),
                    Text(
                      category,
                      style: AppTextstyles.bodySmall.copyWith(
                        color: AppThemes.lightGray,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Text(
                          '\$${price.toStringAsFixed(2)}',
                          style: AppTextstyles.h3.copyWith(
                            color: AppThemes.primaryOrange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '\$${originalPrice.toStringAsFixed(2)}',
                          style: AppTextstyles.bodySmall.copyWith(
                            color: AppThemes.lightGray,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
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
