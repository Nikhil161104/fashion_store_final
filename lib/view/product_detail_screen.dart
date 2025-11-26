import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_textstyles.dart';
import '../utils/app_themes.dart';
import '../utils/formatters.dart';
import '../services/firebase_service.dart';
import '../controllers/likes_controller.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedSizeIndex = 2; // Default to size 9
  final List<String> _sizes = ['7', '8', '9', '10'];

  final String productName = 'Adidas Forum Low';
  final double price = 6999; // INR
  final String productId = 'adidas-forum-low-001';
  final String category = 'Shoes';

  final FirebaseService _firebaseService = FirebaseService();
  final LikesController _likesController = Get.find<LikesController>();

  String get imageUrl => _productImages[productName] ?? _fallback;

  @override
  void initState() {
    super.initState();
    // Track product view
    _trackProductView();
  }

  void _trackProductView() {
    _firebaseService.trackProductView(
      productId: productId,
      productName: productName,
      price: price,
      category: category,
      imageUrl: imageUrl,
    );
  }

  static const String _fallback = 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1200&auto=format&fit=crop&q=60';
  static const Map<String, String> _productImages = {
    'Adidas Forum Low': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1200&auto=format&fit=crop&q=60',
    'Nike Air Max': 'https://images.unsplash.com/photo-1528701800489-20be3c2ea84b?w=1200&auto=format&fit=crop&q=60',
    'Puma Trainers': 'https://images.unsplash.com/photo-1603808033192-052d6b3b3f66?w=1200&auto=format&fit=crop&q=60',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomActions(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              _buildProductImage(),
              _buildProductInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppThemes.darkGray,
            ),
          ),
          Text(
            'Details',
            style: AppTextstyles.h3.copyWith(
              color: AppThemes.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.share_outlined,
                  color: AppThemes.darkGray,
                ),
              ),
              Obx(() => IconButton(
                onPressed: () async {
                  await _likesController.toggleLike(
                    productId: productId,
                    productName: productName,
                    price: price,
                    category: category,
                    imageUrl: imageUrl,
                  );
                },
                icon: Icon(
                  _likesController.isLiked(productId)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: _likesController.isLiked(productId)
                      ? Colors.red
                      : AppThemes.darkGray,
                ),
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    final double h = MediaQuery.of(context).size.height * 0.45;
    return Container(
      height: h,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: AppThemes.backgroundColor, borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
          alignment: Alignment.center,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppThemes.darkGray,
              child: const Center(child: Icon(Icons.shopping_bag_outlined, size: 100, color: Colors.white)),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppThemes.primaryOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Shoes',
              style: AppTextstyles.bodySmall.copyWith(
                color: AppThemes.primaryOrange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Product Name
          Text(
            productName,
            style: AppTextstyles.h1.copyWith(
              color: AppThemes.darkGray,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          // Price
          Text(
            CurrencyFormatter.formatInr(price),
            style: AppTextstyles.h2.copyWith(
              color: AppThemes.primaryOrange,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),
          // Size Selection
          Text(
            'Size',
            style: AppTextstyles.h3.copyWith(
              color: AppThemes.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _sizes.map((size) {
                final index = _sizes.indexOf(size);
                final isSelected = index == _selectedSizeIndex;
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSizeIndex = index;
                      });
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: isSelected ? AppThemes.primaryOrange : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: isSelected ? AppThemes.primaryOrange : AppThemes.lightGray.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          size,
                          style: AppTextstyles.bodyMedium.copyWith(
                            color: isSelected ? Colors.white : AppThemes.darkGray,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
          // Description
          Text(
            'Description',
            style: AppTextstyles.h3.copyWith(
              color: AppThemes.darkGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'The Adidas Forum Low is a classic basketball-inspired sneaker that combines retro style with modern comfort. Featuring premium materials and iconic design elements.',
            style: AppTextstyles.bodyMedium.copyWith(
              color: AppThemes.lightGray,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Add to Cart Button
          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                await _firebaseService.addToCart(
                  productId: productId,
                  productName: productName,
                  price: price,
                  quantity: 1,
                  imageUrl: imageUrl,
                );
                Get.snackbar(
                  'Success',
                  'Added to cart!',
                  backgroundColor: AppThemes.primaryOrange,
                  colorText: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppThemes.primaryOrange,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(
                    color: AppThemes.primaryOrange,
                    width: 1,
                  ),
                ),
              ),
              child: Text(
                'Add to Cart',
                style: AppTextstyles.buttonLarge.copyWith(
                  color: AppThemes.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Buy Now Button
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Get.snackbar(
                  'Success',
                  'Proceeding to checkout!',
                  backgroundColor: AppThemes.primaryOrange,
                  colorText: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppThemes.primaryOrange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Buy Now',
                style: AppTextstyles.buttonLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
